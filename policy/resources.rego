package resources

# The one resource each component creates in each environment.
want := {
	"dev/network": {
		"type": "aws_ssm_parameter",
		"name": "/shipmate-example/dev/tfvars/network",
	},
	"dev/app": {
		"type": "aws_ssm_parameter",
		"name": "/shipmate-example/dev/tfvars/app",
	},
	"prod/network": {
		"type": "aws_ssm_parameter",
		"name": "/shipmate-example/prod/tfvars/network",
	},
	"prod/app": {
		"type": "aws_ssm_parameter",
		"name": "/shipmate-example/prod/tfvars/app",
	},
}

got[cell] := [resource |
	some change in plan.resource_changes
	change.mode == "managed"
	resource := {
		"type": change.type,
		"name": object.get(change.change.after, "name", ""),
	}
] if {
	some cell, plan in input.plans
}

deny contains msg if {
	some cell in (object.keys(want) | object.keys(got))
	planned := object.get(got, cell, [])
	expected := [object.get(want, cell, null)]
	planned != expected
	msg := sprintf("%s: plans %v, want %v", [cell, planned, expected])
}
