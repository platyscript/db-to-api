public string WriteCode()
{
    CodeBuilder.Clear();

    //dab add Series --source dbo.Series --source.type table --permissions "anonymous:*" --description "Star Trek series"
    CodeBuilder.Append("dab add ").Append(Entity.TableName.ToSafeName());
    CodeBuilder.Append(" --source ").Append(Entity.TableSchema.ToSafeName());
    CodeBuilder.Append(".").Append(Entity.TableName.ToSafeName());
    CodeBuilder.Append(" --source.type table --permissions \"anonymous:*\"").AppendLine();
    GenerateProperties();

    return CodeBuilder.ToString();
}

private void GenerateProperties()
{
    foreach (var property in Entity.Properties)
    {
       // dab update Series --fields.name Id --fields.description "Primary key" --fields.primary-key true
        CodeBuilder.Append("dab update ").Append(Entity.TableName.ToSafeName());
        CodeBuilder.Append("  --fields.name ").Append(property.ColumnName.ToSafeName());
        CodeBuilder.Append("  --fields.primary-key ").Append(property.IsPrimaryKey.ToString()).AppendLine();
    }
}

// run script
WriteCode()
