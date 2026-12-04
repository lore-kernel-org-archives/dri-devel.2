Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1EA606A335
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kXu7uPH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EA41112EF9;
	Fri,  4 Dec 2026 11:43:09 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012067.outbound.protection.outlook.com [52.101.48.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FB9A112EF9
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:43:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ShxV/Pwhxrkt/20nEpbKhcvMw3tsqk4kCoZ8ZfC/U7ZOj9zk4K4lGLYPsnrWiltqZtnQo3zzqgUNmLVfO4fPEZ+Sm9KJ8JtGXrJqz6iLnspK6qj6Wdpbf5B5VsYCr0QhJm2Uu9rB+W+8JFDRTksk6r36QJE/ICU4q0Gv7ilymE14hxfl75PZkaljg708INl5XakwLY4Y4Mqjr0xjIQQ1ZndygpLw2MaODCOZsDx/yrzCQ73VocmkE/0CAiNqOSXPviQGrc1FoNNOlZgGJg3OpyYAflr7h2sYPsYC4WeyPj4+duIfITWM4u5mjCMPg2ZdIH47UchguAXwNfsR9MZiFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r79P2TaMHMAr+EVo0fmGpkJsWt6DCTsP3tZLxD2L8kE=;
 b=vXK2k1FJv+XrgMNcRrgRgk1A6wNX9zVKvdW2dELy0IXZE83YCW7BMP72vHXlmmJUbV5DaGogBzvJQ/AdZ3T9c4tgoLdtKo/NRVsBY6C2u/To8mKm4/yOSvTNfKZFoNSj9OcKkMyhelzb4PwMVTdES5d8mwJxUiMyyq2shGPxlNT+qTmI8n+9BbujgbKjBJBW7+ULnmB6hWqQV82zijIPU8CLylZkQnmLSc6AGLrT7Y6fXs6RK7dPYhqTHcbuiUGjrqckEyGjVp+N09/L4TP3gq/OpQXlV4LDwoFPgeS5na4VNYr69A6t7y9tGIVPmoF5uPm51KYN3ZSReESZWa2Brg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r79P2TaMHMAr+EVo0fmGpkJsWt6DCTsP3tZLxD2L8kE=;
 b=kXu7uPH+WLcE1sM+6XH1/AOUXnTt2DPuH5+lRmMuRlxTKTdftuXT3Z+34vAdpU/NPMbhPtax4Dy/8bQcS5zWx3U5piGVRPWHK4LbJySkc+uNquo0X3Y63v7CxjHCg5UIKX7DYHz1A7RcTpF89Q0O8joA3XfaU5sSiSweEwkAlRgPZtM2EaRv7nKpMHzgRwkL8QEuI7Wsn0ZZoNrvcgzxHHD7zwju3ptVPkixhbLJpbzWUxk5PQJffNHPOUrT5cQMokikjB25dqvLygI4s84iC1IiiMI+3PldS3HlDTFpCHY6LAhQKvAccrB3mkKldtZzAEtruG3oB98Csxx3vd2usg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4SPRMB0040.namprd12.prod.outlook.com (2603:10b6:303:186::22)
 by SACPR12MB048696.namprd12.prod.outlook.com (2603:10b6:806:542::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:43:01 +0000
Received: from MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac]) by MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 11:43:01 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:42:57 +0900
Message-Id: <DNBX6Q4QNPBA.YD1QCKC4X80A@nvidia.com>
Cc: "Gary Guo" <gary@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Gary Guo" <gary@garyguo.net>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
 <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
 <DNA9RV0UX5G4.2TDR5PSQM2FPC@garyguo.net>
In-Reply-To: <DNA9RV0UX5G4.2TDR5PSQM2FPC@garyguo.net>
X-ClientProxiedBy: TYCP286CA0167.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::19) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4SPRMB0040:EE_|SACPR12MB048696:EE_
X-MS-Office365-Filtering-Correlation-Id: ac0285f7-df92-403e-58ae-08df51fbbf48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261028144727099003|10067099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: V/9mD/C7G+p9HvGHDBLxcjqvLmp5DlQ8bd5ZUTXKjgqFkpY1c3h2xnMsbRNEJijbIsE1WD4nlBt9PVKtfAfS5bqrG2cDVRtatYOm1EcJFC3rDbI0IPk9wkrlUnQQLhJDYdm0lbqvQBAFDsv4EDBKAPBI2GUhd6qM58eLCZo4lrmAKHJ67PBGxesnAJaXGjfIUm2oe9xwBJMcr1QD6r0pyWFAIO8n5GLnOcy0QOAAi/JZFoI4iMUO+iIPUlgOOXvCW4BbVx7oSXBDDsIvqiXf4bkwuXqs+3DMvxbH/s/2ZhiQxWX/LP0XbtUqIRp5o9glRLWpw/FbvjLhNrf7U+5y6zCu0s7RdAoQTswYT8ASJL49d17UkwFdeMi43sz7t+BqvYBzIixWJofLbGw3SQUuN2ABHcB+AzBlaJx+CiHk7VguMHxCv5OSIOWuWP4EV9ugu5Qsyt5nL96NsFNTbCbIpz7azOpy8K5RAOeSzG700p7RWZoRlRv7q6v2AeIGNg5SpMD0lhsRdeatKb5Je7IaMg8RJR4koPGvtsc4MAs/U/hnXEH3J1YBo75zmdhVnTqFO9yIC6r3bCCOZnJs4rJ7itn6jiohcx0VoWTTAKH0ZLpMDf0bP1couJjiNxdr+xfbiNMog3s7cZOs8ARvqFVe8hU5sA8YVdtl1orRj6Yu19M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0040.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUhLSVJSSFpnbTBraE8rZ2t0ZUJ0eFJrZWNFYWhXbFJ6VUhxZ3BMK1FXa1c4?=
 =?utf-8?B?R0pHK3lTVmpQUmRxTFdETW1OczVrMEZZSDNUM0R6c3FUV2l4ZUE5TjNjMTNO?=
 =?utf-8?B?UUp5a0VVUUxVM0lzbC96OE9VUytVcUFObUtkNVNjeDl1cDY3TTVCNUh3dWgx?=
 =?utf-8?B?a1Zva0NxcTMyYzJlVVRXNy9iUWJadnBvKzBSRU9aMjVyVVZQUVZqZDluZDlw?=
 =?utf-8?B?YnBkRjJTcG9xcUZEbmhOaktTa3pxNW9meGlSUHVJMm5MV1J3c3c0TzVndzVO?=
 =?utf-8?B?L2JMTDVMc21sYlY3UHhWUWNzTERYVmlmWGgyMmVhcWZWblRiWHRKNzFIZ2hJ?=
 =?utf-8?B?cU5kSk9Ya21MeXdKaUJlZ3BjUUxaSEFiVnQyc2xUOEY3cFdiYXJpVkdjTlB1?=
 =?utf-8?B?OUtNOFk1YWQydE5PNFJ6OXNIQndrZFlvM2NSRy9CdlpQdFZjdVZSMUMvbElD?=
 =?utf-8?B?ZE5oVXJlbHFWVktubndTaUhSZjBUTE1PWWxYKzJWYi9zbHMyaFdFWXJTSUhD?=
 =?utf-8?B?eEl1c1hoRis2NUZlK29VOENwVGF6SWEyYkhXY0plbFJ2WlJpa2ZZd1hxTS9G?=
 =?utf-8?B?b3NXSDlPelh4NGx4d25NMWl1Q0FjZmZrclhzc2xoQUF3SXMyTWY0eXJqWnJT?=
 =?utf-8?B?aUZXT3FoekcrVStLUklMdTRtdlN2VlBuZ1hsM0dwZVpHMVdUSmlPdlBITXJw?=
 =?utf-8?B?WVNBRllMMGd4MEpRTnlZWTY3M3EwTlI4S3dxa25kU2cwOEozcmhBeTZrekN4?=
 =?utf-8?B?UmhNVzFybHcwczdDOFpUZUd4SzR3dFVxbXpOSGVlZ1lUSWR6cWJ0MWF3VDBI?=
 =?utf-8?B?U2hMb1hxNkZra1pLQmhncW1wY1JDbmdJWGpUTW5vSlNsWTRaM3JPVWNoTkhM?=
 =?utf-8?B?SklCc2o2NjNSU2VDRDJzczVoMC85dUpCbG0zMEJQa0dCQlNPeFVXUXpiVko3?=
 =?utf-8?B?QWxUOFpGTVVOQU9wcEFQVXFmWFJYczhTYzJDMU02Qmlta3ZUT0NJOGpYZ1RM?=
 =?utf-8?B?K3VLVzJzOWNBeFdONDZFUFEraW15TkFld3ZRNTBESytTMVYxd0l2ZUVOVWhS?=
 =?utf-8?B?S3A3WDVzdFdLbWIwZ3k1RFR5ejlMUFRkbWFxcGdDVDNyRWpocFhJUlhYamJr?=
 =?utf-8?B?WXRPc056TWQ3cmQ4YkpDS1Z1cWhIS3hkb0loL0F5eDNyK0gzUTRTVGtLRW5h?=
 =?utf-8?B?WXlub2VSaE9zSEFjTmNhbXF0VWV0b2phM05uUGlQcXppVTdyRnhqODhRcGlp?=
 =?utf-8?B?NkhZb0NnZE8xcTVIOWRlek9TUkpRU2hEUlVueTJoQ01rdFpkR0RZcm56Nzd0?=
 =?utf-8?B?NTNqV3JiUW9hMFdvZ3Q0aEU3L1p2dUZ0MTR0OHhhM1V1YWFsSmNYMnNiR2Fu?=
 =?utf-8?B?U0JqbDNMU1Q1YXZOTkprL1BaYjZMaXpUemVHUnVDcUVwRzg1RFVXemExaDZp?=
 =?utf-8?B?K2Zkbkg5TllTWFF6RGtIdlovVEF1MVhiclkvUzA4ckhUZjhidmlnME1VaEVK?=
 =?utf-8?B?V2xoZUlvb21Gc25NYmtOVHNQbjhneEs5K1dpMGIwZ3o5TlRqa0tEcVp0V1Vh?=
 =?utf-8?B?N1g4QmpWTXcvUUlOOWlBeXRMWkNTV25QT3YvbmhCcGVOaC9XekJjODk0TjE3?=
 =?utf-8?B?MVF2ZXM4ZHg2bmtwOXFmcG5PY3BRcjducTFYQnd4WW1lWStWSWNQSEViY05O?=
 =?utf-8?B?aFRibkdXUW5uVnJpMWl4VHBRUjl1YmUwTUk3eXVBSkNlbmR5OHZUVU9CTHJa?=
 =?utf-8?B?RWdONUFwb0tIMWRlSEp2SFdLVHNvYXFEVnROY2I4aW12d0p1OG1VZFRrTmNv?=
 =?utf-8?B?TWdZN3F4OE5DaEFmNnoxd1QxZ29uSkllWkZRSWp4YzVERlh2aFRseURrVC9k?=
 =?utf-8?B?eUJFTk9hOURmbkVlWVZ1ckwzNjlJSUo4UVZHd1dVNW1hTDUxMDVHSnBWaDZ5?=
 =?utf-8?B?NDNGR3ROaUxoZTNHSEtVdlpPUGwxREhyQVBiTTB0bnJkWGdHdEMrRlRuZUVD?=
 =?utf-8?B?VE5lQm5XVUs1WHptUEVadytSY3RSYVlaN3RMNmNuQzNiMHpqSEZSWE9EVTlH?=
 =?utf-8?B?bS80YmVJYVVOQTIxZ3ZKKzRWeUlhTnc0YnllVkFTUlptK2MzcmFzaEl1Wllz?=
 =?utf-8?B?MHZYR0JXOUtPamp4dnV2VU1sOXZhaWd2dWVzaUNqc3NucUNLNXgzUW9xTFVF?=
 =?utf-8?B?SXZBVmREYy9GNnhqMngwZTRrVllGclc2VUIzTjRQazNHMXFGMU9QK3lBcVVD?=
 =?utf-8?B?WDhONVdSZ2FuZVF3Q2ttK2hnQkxvblgzUzlSTW5ORmNtMWVOUEFRQmdQZE9m?=
 =?utf-8?B?UkRLMVRrdGg0RFFPSmY0T0xzTFJIT0cwZkxiRHQ0eGx0ZWFxZWo4N3luRHlL?=
 =?utf-8?Q?D6hE6ymBrRx5XYx8Is5VHMVkFcz821TjJ8wBs4M1C6zOC?=
X-MS-Exchange-AntiSpam-MessageData-1: ZDeAQ703B/1O2w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac0285f7-df92-403e-58ae-08df51fbbf48
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:43:01.0971 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Q4PCAuU1o6Z64kj8EK0lqTpPYIvCz3sU4hhz5qNDXIjugxi8QT+MzWoRrig7kIs8G32AuE+iI9u3ASmxfLx1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB048696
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 10:09 PM JST, Gary Guo wrote:
> On Wed Dec 2, 2026 at 6:56 AM GMT, Alexandre Courbot wrote:
>> On Mon Nov 30, 2026 at 10:07 PM JST, Gary Guo wrote:
>>> From: Gary Guo <gary@garyguo.net>
>>>
>>> Migrate users of the Nova's internal `num` module over to the
>>> `kernel::num::casts` instead. `FromSafeCast` and `IntoSafeCast` are
>>> migrated to the same-named traits or their `Arch` variant; `uX_as_uY`
>>> methods are migrated to `FromSafeCast`/`IntoSafeCast` outside const
>>> contexts and migrated to `cv!` macro inside const context.
>>>
>>> Signed-off-by: Gary Guo <gary@garyguo.net>
>>> ---
>>>  drivers/gpu/nova-core/falcon.rs                    |   2 +-
>>>  drivers/gpu/nova-core/falcon/fsp.rs                |   4 +-
>>>  drivers/gpu/nova-core/fb.rs                        |   2 +-
>>>  drivers/gpu/nova-core/firmware.rs                  |   2 +-
>>>  drivers/gpu/nova-core/firmware/booter.rs           |   2 +-
>>>  drivers/gpu/nova-core/firmware/fwsec.rs            |   2 +-
>>>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |   2 +-
>>>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   |   2 +-
>>>  drivers/gpu/nova-core/firmware/gsp.rs              |   2 +-
>>>  drivers/gpu/nova-core/firmware/radix3.rs           |   6 +-
>>>  drivers/gpu/nova-core/firmware/tlv.rs              |   8 +-
>>>  drivers/gpu/nova-core/gsp.rs                       |   4 +-
>>>  drivers/gpu/nova-core/gsp/cmdq.rs                  |   3 +-
>>>  drivers/gpu/nova-core/gsp/fw.rs                    |  14 +-
>>>  drivers/gpu/nova-core/gsp/fw/commands.rs           |   2 +-
>>>  drivers/gpu/nova-core/gsp/nvkv/decode.rs           |  18 ++-
>>>  drivers/gpu/nova-core/gsp/sequencer.rs             |   2 +-
>>>  drivers/gpu/nova-core/irq/interrupt_tree.rs        |  20 +--
>>>  drivers/gpu/nova-core/mctp.rs                      |   7 +-
>>>  drivers/gpu/nova-core/mm/bar_user.rs               |  20 ++-
>>>  drivers/gpu/nova-core/mm/pagetable/map.rs          |  18 +--
>>>  drivers/gpu/nova-core/mm/pagetable/walk.rs         |  24 ++--
>>>  drivers/gpu/nova-core/mm/pramin.rs                 |   7 +-
>>>  drivers/gpu/nova-core/mm/vmm.rs                    |  17 +--
>>>  drivers/gpu/nova-core/num.rs                       | 158 -------------=
--------
>>>  drivers/gpu/nova-core/vbios.rs                     |   2 +-
>>>  26 files changed, 94 insertions(+), 256 deletions(-)
>>
>> There have been a couple of efforts to do that already (most recent
>> being [1] IIRC), but landing it has been tricky and pending on the
>> availability of `cv!`.
>
> I did searched the list quite extensively and I didn't find one in this c=
ycle,
> so I sent this one.
>
>>
>> And with all the code landing in Nova at the moment this is going to be
>> difficult to apply, actually this already results in lots of conflicts
>> on today's drm-rust-next.
>
> The good part is that if we skip removing content from num.rs , then you =
can
> just leave conflicting file untouched and leave the rest as follow-up?
>
> Or the idea is to avoid this introducing conflicts to the patches that yo=
u're
> about to apply?

The latter because there is a lot of stuff in-flight at the moment, but
we can have a LLM take care of that.

>
>>
>> If we want to get this in soon, I think a good point to land this would
>> be after the r000 switch and before we start landing the vGPU patches. I
>> can point you to the tree once I have a better idea of what it will look
>> like, or I can revive my own patch if you prefer.
>
> Not necessarily "soon", but given that we spent a few cycles on this I'd
> definitely like to see this landing this cycle. The time point you sugges=
ted is
> fine; if you let me know then I can do a quick re-spin (or if you want to=
 send a
> version for me to just review it's fine too).

Yeah we've been at this for quite some time already, and such a patch
will always trigger conflicts anyway so we may as well bite the bullet
now.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
