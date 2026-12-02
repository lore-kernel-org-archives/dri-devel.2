Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1745606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KNTAvbSv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2284810EAEA;
	Wed,  2 Dec 2026 22:00:27 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012043.outbound.protection.outlook.com
 [40.93.195.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E06111254E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:00:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/wIKoFpeTchXyDYDYIYppfVto7IDmQXhNaDohcJRPYf3f4UOAglPQN35iKlWJiq68RcUo6zb04b3iaIDBujCAiLFEtU5sYom0gDYY0Q5A95UlSUrR9bhKq6XA0BZlH4NqGcup+KfUDc38UcBz8Zrp4x/2RjcQCr9YqI7iuSaJX8Bo4Jjxjt6R4U6FNCjswK8Z2c7b4lgajI2eHBQ0Lzvv4Wq4XbXggadLAKrOPI/whSLubVigo0+koT9lsMuLJ+pwxWth+BeUOLKbY05ikmNbwBpGvCve79vF++yIAjebWDh4Dhvfo3hdqPJt6RgjRSs5uGWNBs2l0vojYhv3nObw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RdH4/T7M/1g29Xj8IkegW4bVDDibkcOXVI+IclMcBgg=;
 b=v+XS95WU1zhUfVhJi9pMnT9MrWrJR/no/6h0UaO1GpDM/NUWMnwz5Sm49ds0IzY1w/24HsuJ7gKWu9TyXiFLcqdpiRFPRdEKBcbbEx4B3FeiOXZScIFSwHuqP/doAj7q9WnAVYsScW/6EHL+K4t6T8cMzga7cYO6NEJEYZtaL1jhyENqIh3CtTXBaxx1RC4Ug5Ge3gPUyLKVLfZz4rGsgBv1o6hqGV1ijw0oXYjD+6PWNXolXKgPf0wuNlzYgUjiLNhHTmPileBsrRffE6kUfW9yLT7f8WVnU7cqlOvCY8YHkAEuGVpXGfB6J8LCbU3XDMAisdeWAftAUIg7/u+vyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RdH4/T7M/1g29Xj8IkegW4bVDDibkcOXVI+IclMcBgg=;
 b=KNTAvbSvjx3lOme1RpkIF+UcouUBlBUY1hZP63lrx3ogef7W35/otS78ZRn9vMnKvburIi3h/Yxcbk+YCcsjIYmC2qAiVA2O/ZOlibjo9OdgAuh4jdEAMpJE7iwDU1rlUWDeWk8+7EcVm+PKDEpA7/sGYLNYiiGc2ObdBHZxnhY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS7PR12MB5768.namprd12.prod.outlook.com (2603:10b6:8:77::18) by
 SJ2PR12MB8943.namprd12.prod.outlook.com (2603:10b6:a03:547::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:00:12 +0000
Received: from DS7PR12MB5768.namprd12.prod.outlook.com
 ([fe80::5d2c:ba94:5102:679b]) by DS7PR12MB5768.namprd12.prod.outlook.com
 ([fe80::5d2c:ba94:5102:679b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:00:12 +0000
Message-ID: <444f6c68-8571-436a-a763-f55e236bd472@amd.com>
Date: Wed, 2 Dec 2026 15:00:10 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] dt-bindings: soc: xilinx: Add Versal AI Engine DT
 binding
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Gregory Williams <gregory.williams@amd.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118233211.4121361-1-gregory.williams@amd.com>
 <20261118233211.4121361-12-gregory.williams@amd.com>
 <29fc3b0b-1ae8-4939-8d4d-4bcebe80e4cc@kernel.org>
Content-Language: en-US
From: "Williams, Gregory" <gregoryw@amd.com>
In-Reply-To: <29fc3b0b-1ae8-4939-8d4d-4bcebe80e4cc@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CY5PR03CA0007.namprd03.prod.outlook.com
 (2603:10b6:930:b::39) To DS7PR12MB5768.namprd12.prod.outlook.com
 (2603:10b6:8:77::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB5768:EE_|SJ2PR12MB8943:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e6d1b8b-a2ca-4c97-801a-08df50bfa34d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|261022105027099003|10067099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261009221227099003|261009223027099003|261009220027099003|261009221727099003|261009223327099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: C7YBdtkAK349ztn1JE9aDpVGRkmxyOXGHUqDOSyUvIGPkADVuuJjGM15IASDxeVRHJ7/aG9kOAxNr8EcmAGIZBhBoF0M53XulsvaewtiJvM/WJCIBPM2Q1eTpDLsKZmvh/tcECSZjT6822cDr2/Nsis6DCfbRiOcOWGJQAIzoii7LRq1fyXJ5LrfQ2ZQtpRkjeb5PZ9we0hmXf3D5KF2BTu08HVN0/WTVKkh8XoGPMwvFVJrTufF0KBm9mXkYUnBvYWfw3tUrocQLv4ypFeXmzREDeGlgSYhxNgNfb6mtCWoR4d+GBfI17fofO9Tn2cN9q1YVOtmn7f//sg91zoOWVxJnw1Jc/yjTpYslvMtyUW84rrJMyVLSBY8NzHXeLG8KTBA6tjItIz2Gd1ZNye+a1fo/kHhyVUHrrJjKNgZjTx9Eypr3Yz4fWKb2/Z1j2eihs1XroI9bZR2O8gYUg9Vt2cSPZ4AQvJh+tZimFo1yYDiGsFhbiStfOlraK1haX5/gRS+fPh4qHOZgiNKj9EZ6FGBryK0ihRGDJ5cXfKs7NV9GeavZ27dkYFf5Q+HNwLy0smx7NI1MMZa9i+rzzAL/cFC0Rds1uoPDR1QkYjcqYtxLPYwVRQJm8jz+DRMppzD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR12MB5768.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009221227099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009223327099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUJBQS90UWRJaTQwNzJhcld4bitlMVE4UVVVQkk3Nng1SWJOQnBQMEovWkti?=
 =?utf-8?B?V2VlK213UE52TncxUlhyN0tEM2ZqZEFESG90VjNOU2g1ZVVKZm1yd0NkSmFt?=
 =?utf-8?B?SGxjRkdUcnVpaU5HdUZVZElCeDNSRVMzZ3dibVc2Nloxb2tjVmwyYlZSbDZi?=
 =?utf-8?B?aDB0enFRaFlvMmFMVmxtOVJxeVBZRmFiTDBpTlA0OUxsU0o1SmpxNzdGMWRu?=
 =?utf-8?B?YXZCOGI0czRSSnRuT3VzQlN1aWkrdjhjdU41QUYwUDZOL2VyK3hPUVRWS3JL?=
 =?utf-8?B?ZHZYcWszY1NGYmUzWFQ1bFlpd0hYd0lhbzVwVlBJa0ViaitRdUtON05nSTFj?=
 =?utf-8?B?L2FTM1Y4S21LdVBuOVc3dm9BZ1NOYys1ZERWYTRtZ2xocmFUTVBoN0k2K1Y3?=
 =?utf-8?B?NExyNmplQWRTTERrN1dmS21ZN2NpdHpjTjQycUZUdmREMDVYendqLzBEOVZK?=
 =?utf-8?B?VlVvZVNyN0RLWkhIV3NtRUM2emp0M3NtNkxWWGZIMVpxY1lsZUhBSXJPZm1N?=
 =?utf-8?B?Z2JVSGFCK2hxNDVYRW5qR2hUQnJkdFZyNnRkTS9hV1l4c0N5OXZZcW1GbTVv?=
 =?utf-8?B?QlVObXZPY2JRVzdHVHprM2tTYm4wZ2RFSmVlZW5iR05aQXFET3ZtZktNdlJH?=
 =?utf-8?B?NU5nSWxyY0JCM0lsVFVwQTNHdjd4cmJrcnhTRjNQeEJtRWQrOTVoYnc3dTIv?=
 =?utf-8?B?SXNCR05CWTRwTytnV244NUhXK0VJTDNUblFJR09hWUlRUDlpNFFVRHZxalJY?=
 =?utf-8?B?TzArZTcwcmRZcWJDR0E3MXdXczY5alNoc3dPakdIRW1KOHVQNGkweWlNZmh2?=
 =?utf-8?B?aDh0Zm1GeWtVUmRkdjZrNFlHU3BoQ1BzSWRSK1dsV0VOcTlkRnZYRE9jU011?=
 =?utf-8?B?TURzeTlkS0FZVk9LaVNFNGRZUm5vYWtzNGFUN3RvczMrdlN6NVhubjBLVFRt?=
 =?utf-8?B?RmNJZ1V1QkNBSk1Hbk1mU080Q2MySmdyQzliaE41ZnNVZHNsTzJ0TWM1OEFX?=
 =?utf-8?B?MU96dkk4SmpZVGZ0cFliODVtelM5Mzhlcm51Z2ZRY2tpRXg5eXZUSnpDRDBs?=
 =?utf-8?B?UkdNTzdBdUdhbnBpdGsvM296dnBIelRjaTYrYWtEekRxcVV4RlY5NUdFTmtq?=
 =?utf-8?B?NmFZSHdnaGc4YVlndmR6TStjRFp6K0JHS3hjTE9QZFRXVWZSZm15RjRLZ0Fp?=
 =?utf-8?B?QURydU8zOFpWdC9qdmphd2dWMm83R1QrbVI3cENLQ0F5OS94bHBqV203YzNR?=
 =?utf-8?B?R3JqTVV3ZEhwOXBpZ3RpR0lrZ3R0b1NzcnoySHpSaEVjYmNZc2p1YUFFbUwy?=
 =?utf-8?B?eE04c2FsY3REMTloRzl2eklhNmxqVU1Ld0VqWHJ2bm5PODNXbjRQMzdST2lr?=
 =?utf-8?B?UWhwSXZFSzVpTStNYlliQ2N6UHJldVJvL0IxbU11TkFkRWl6a0xHV1Z5Uksz?=
 =?utf-8?B?OGtSOTg1cU1RazZxN1d4aXBEb0JvVlpNNW12SEFKdHgvcDdBdXZmN2V3eU1C?=
 =?utf-8?B?N1h1azhXRnBGajQxSG9NVmhtZ01KZ1FnTHQ2YkRvUjJIbktWamRsUGJPSDFv?=
 =?utf-8?B?SDN2ZnBqak4xdUFJektzNjloZnpjMHMxRnpuWWt1eU9SanNwUTI1ZDZEZkRF?=
 =?utf-8?B?ZUZpZ3ZNcDNZQXVyQlZzY0J6Rjk5cHVlSG9jelhxcVBydFhZbGVzQjBYdG5D?=
 =?utf-8?B?YTNHVDdjSm1VZ0Y0akp4bXY3UndIeXRDSXg0Y0Y3bzF5MXp5YnVYNW90Y25I?=
 =?utf-8?B?Zi82RHdpRmJCT0l6MUNvMS9aZFREcmdOOVp0bS9KeFNUOEVuWmVqK3N5Rjd2?=
 =?utf-8?B?U3Jtb0NGZzd1Q3lpdkpCeWlnWjdFMng1U0E1cjJYZ1BuZmhiSkxySjU3R3pV?=
 =?utf-8?B?TndSNEp3WFRDbXAzRUVVNEtiL004azVlUktXWWZWSXNka05QTStMdGpqSUVQ?=
 =?utf-8?B?YWFKMjNRYXYycFRxYkgxdlZZYUdLUEloMGtvQjVOVldmYitPdU5KdHgvODMr?=
 =?utf-8?B?a2JtY3V0SzlxT0ZZU2xxeVY4ZUE5eGdsMjBwTmhvWE1BK0U1Q0FNOVBaZDAy?=
 =?utf-8?B?bW1lbHl5Y0xrTzZkcjB6WE9Jd1MxYmwzbzc3MWN3ZWtRcmNvbVNFSlJLY1ly?=
 =?utf-8?B?QjlCUk9wMHJ1NjlpSEFLaWU4YnI1ak9Qb1c3UFNyVFRkdS9PelMydkNrMnkz?=
 =?utf-8?B?L2RLdlB5MUdQcUgvRERJQzdTMzE5bmtzSmhGOW01cXYwRFlMMDh6WlNDUFhQ?=
 =?utf-8?B?cnMyUzdmcERuejdyYkVkOGp2ZGUwWDJzVVBmejQxOTB3RER4UGhlMFJ1cEdO?=
 =?utf-8?Q?NbXG+HDAAO1cKqblYQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e6d1b8b-a2ca-4c97-801a-08df50bfa34d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB5768.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:00:12.1284 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0sFfbVx8INBsTvpIA2JFRMK9rOliqPLBvMSIZX9HaPMPBpVnh6aUYtkFpBzkz5Va3YyZZCDyc/gJ/HYQfVU/zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8943
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/19/2026 3:59 AM, Krzysztof Kozlowski wrote:
> On 19/11/2026 00:32, Gregory Williams wrote:
>> Add documentation to describe Versal AI Engine device tree bindings. AI
>> Engine is a tile array based processor with many cores and local memory
>> cache. Data routing between the cores is done through internal switches,
>> interface tiles are used to connect to external sources such as memory
>> or PL. Configuration registers of the device are accessed through a
>> memory mapped AXI address space.
>>
>> Signed-off-by: Gregory Williams <gregory.williams@amd.com>
>> ---
>>  .../bindings/soc/xilinx/xlnx,ai-engine.yaml   | 61 +++++++++++++++++++
> 
> Soc is dumping ground of things which do not have clear function. This
> has a clear function, so place it with other DSP/accel/NPU.
Will move in V2.
> 
> Subject - you almost hit the bingo. Missing only schema and YAML for the
> full one.
> 
> A nit, subject: drop second/last, redundant "DT bindings". The
> "dt-bindings" prefix is already stating that these are bindings.
> See also:
> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23
Will add in V2, thanks for pointing me to these docs.
> 
>>  1 file changed, 61 insertions(+)
>>  create mode 100644 Documentation/devicetree/bindings/soc/xilinx/xlnx,ai-engine.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/soc/xilinx/xlnx,ai-engine.yaml b/Documentation/devicetree/bindings/soc/xilinx/xlnx,ai-engine.yaml
>> new file mode 100644
>> index 000000000000..6c97b5f0fb03
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/soc/xilinx/xlnx,ai-engine.yaml
> 
> Please read writing bindings document. Filename must match compatible.
Will fix in V2.
> 
>> @@ -0,0 +1,61 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> 
> Why not using recommended license? Why doing this differently?
I will change to recommended license.
> 
>> +# Copyright(C) 2026 Advanced Micro Devices, Inc. All rights reserved.
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/soc/xilinx/xlnx,ai-engine.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: AMD AI Engine for Versal SoCs
>> +
>> +maintainers:
>> +  - Gregory Williams <gregory.williams@amd.com>
>> +
>> +description:
>> +  The AMD AI Engine is a tile processor with many cores (up to 400) that
>> +  can run in parallel with some devices containing local cache (memory tiles).
>> +  The data routing between cores is configured through internal switches, and
>> +  shim tiles interface with external interconnect, such as memory or PL.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - xlnx,versal2-aieml
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  clock-names:
>> +    const: aclk0
> 
> Drop clock name. If you have to use output clock name as input name,
> then it's just incorrect or incomplete, thus just drop it.
I will drop.
> 
>> +
>> +  xlnx,firmware-device-id:
> 
> You don't get device identifiers, sorry. See writing bindings.
Will check this in writing bindings.
> 
>> +    description:
>> +      Device identifier as defined by Versal firmware interface. This value is
>> +      passed unchanged to firmware calls.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - xlnx,firmware-device-id
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    soc {
>> +      #address-cells = <2>;
>> +      #size-cells = <2>;
>> +
>> +      ai_engine: ai-engine@20000000000 {
> 
> Don't use your own names. It is not an engine.
> 
> Node names should be generic. See also an explanation and list of
> examples (not exhaustive) in DT specification:
> https://devicetree-specification.readthedocs.io/en/latest/chapter2-devicetree-basics.html#generic-names-recommendation
> If you cannot find a name matching your device, please check in kernel
> sources for similar cases or you can grow the spec (via pull request to
> DT spec repo).
I will take a look and change to something generic. Thanks for your time,
I appreciate youre review on this pactch.

Thanks,
Greg
> 
>> +        compatible = "xlnx,versal2-aieml";
>> +        reg = <0x200 0x00 0x01 0x00>;
>> +        clocks = <&aclk0>;
>> +        clock-names = "aclk0";
>> +        xlnx,firmware-device-id = <0x18224072>;
>> +      };
>> +    };
> 
> 
> Best regards,
> Krzysztof

