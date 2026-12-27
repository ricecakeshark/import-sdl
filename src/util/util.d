module util.util;

import std.algorithm;
import std.string : toLower;
import std.array : Appender;

// typedf + define
string generate_enum_member(
	Src_enum,
)(
	string prefix_src,
	string name_dst = __traits(identifier, Src_enum),
) if (is(Src_enum == enum))
{
	Appender!string result_str;
	enum string src_name = __traits(identifier, Src_enum);

	result_str ~= "enum " ~ name_dst ~ " : raw." ~ src_name ~ "\n";
	result_str ~= "{\n";

	alias members = __traits(allMembers, Src_enum);

	foreach (name; members)
	{
		if (name.startsWith(prefix_src))
		{
			result_str ~= name[prefix_src.length .. $].toLower();
			result_str ~= " = raw." ~ src_name ~ "." ~ name ~ ",\n";
		}
	}
	result_str ~= "}\n";
	return result_str[];
}

string generate_enum_flag(alias SrcModule)(string name_dst, string prefix_src)
{
	Appender!string result_str;
	enum string src_module = __traits(identifier, SrcModule);

	result_str ~= "enum " ~ name_dst ~ " : "~src_module~"." ~ name_dst ~ "\n";
	result_str ~= "{\n";

	foreach (name; __traits(allMembers, SrcModule))
	{
		if (name.startsWith(prefix_src))
		{
			result_str ~= name[prefix_src.length .. $].toLower();
			result_str ~= " = "~src_module~"." ~ name ~ ",\n";
		}
	}
	result_str ~= "}\n";
	return result_str[];
}
