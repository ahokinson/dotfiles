/**
  Wrap optional values, enum variants and raw RON in the tagged attribute sets
  expected by cosmic-manager.
*/
{
  ronOptional = value: {
    __type = "optional";
    inherit value;
  };
  ronEnum = variant: {
    __type = "enum";
    inherit variant;
  };
  ronRaw = value: {
    __type = "raw";
    inherit value;
  };
}
