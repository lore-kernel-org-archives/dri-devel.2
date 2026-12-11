Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB1D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TnzBmNqC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BED6B10E25F;
	Fri, 11 Dec 2026 05:08:29 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9026B10E25F;
 Fri, 11 Dec 2026 05:08:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CWgctvAAyXFzKLmmSRoCt2vlBcMpk4+YLW3Lxx6H+49j3yYknF4M/sXYEs59WXm1WfdHBVpMhyCWAqLKxPFRN953+GdLIOwrmltDRHlkOR5+eRotN66F4wd9h0+Bpc2pHwFMIHrQhn3+ooiKbZ+aYzM8hIAW1RT3UYTWT7jhCnugG9UKF1Ib28O0RWk/W3ziyqNk59Yi2dkuXJYLelx/u+6YfnYm8d4VQ8wVJQhVXLewbXwFfQIIAvegAU4QQBphnm3XvAwha7hFmR6Rtro59Y3N7//slnX8LPtK/LTE6RBlJGR1PsLda2VUCZ0C7cYq/UEtns6atFHbstDluye6wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNCGXkYQCK8wKu4Fxne1eJqwHgCWuSZBppchugysmSQ=;
 b=uOw6TdytvjmMo1F4qB40zCdMmMqu6HrUkmlmHX6OdK8nyvUFwQ3dCMVmDoXrF99ADeRf9j/OV6g2IsHbnEv9wsoyjSg2fSIjD/c1A/iXTtzQ/uBXlhEEZnJmNYBN2GVbcqMGrFlTb0V5Op0xBcYl9YQJCuKrgD6/XzowxUrm3byv61XJvvveKLeBNs7xxRtiNwa2u6OvvuM1NhYGsDNsTvaWwnQzj3iCCTXl4jsprpJrzDdPz7QDYtyB1Maz9TUD7wsGMz7l+2eYGpFFz6JToJ8vZC5oClulRuSYQvMdzU3KpUCCpDExu1tBV6igxlW21rsXqBtJdWDWlUaizsf3eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iNCGXkYQCK8wKu4Fxne1eJqwHgCWuSZBppchugysmSQ=;
 b=TnzBmNqC6L+3BRvXOVWlXDKwc2CPwzG7z5gwcdlU/5W8P06Agdz3aY7yn8csFZ8KS/IhiKqR3SSm0ANjejP8BROrzowh8S2tDSz5LIfpbyHa7fUQEmHOP/Paprj0Qlmb2aP9YjOscSvXFvlgD4UjonxUFAOZeezS/R0W8gUuURp1ElHJLlbCOZfiaBANiokCgLUB9JOix62eH9NV48ElmO36XpqEJbKxi9pqLzYfvjibyJFwNPOnm+GA4PqXkCOuV+QqcMCD+HtWMHAtWpUztYhCs+QenP0EH4Hv56P3uQrpPrSSL6Ci3vNn0PFGhI6jpBAyusYngfwQTZOMwwH9eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW4PR12MB6825.namprd12.prod.outlook.com (2603:10b6:303:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 05:08:18 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 05:08:17 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 14:08:13 +0900
Message-Id: <DNHN6B9UUE2L.UBT41ZIAAC1E@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 02/15] gpu: nova-core: gsp: add the GSP_INIT command and
 its reply
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-2-b1463ec6dae2@nvidia.com>
 <DNBROMJSGX8J.J67YUIZ78CWG@nvidia.com>
In-Reply-To: <DNBROMJSGX8J.J67YUIZ78CWG@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0122.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::11) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW4PR12MB6825:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fd26519-04a4-4eea-eaf9-08df5744c3fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|4143699003|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|10067099003|261022113327099003|261022105027099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 9aCUCBzipI/sGIVywooxkj26PugOcYmXY7UjQn/yKHKPPR9b07l63vjytMWpxmG1VAB0lrYSurXPo1aBEL7fbobfGdgroMfasii/kcamgyrsTPcODaXbuTdA21Su3vFThCgXzpsMF7arAWc8PYnYU3EqXyP/zV63AB1J7yAXpMVg9JU2sQdazr4HAA7fupEGcs1uGyI5JZQmVW75j92gPq+5ntC4qbxSrX2phcKBxnpMnHDersCirqgl2JKHUesVJ59rlytHqIrNo9ldfPbIYGy5N3XDXjfzWtdEzMIMO+Rq0u88gHhYsuT0G1bHJWn+Vy79XYwnQk8x4ArrR1YmEc2IvqZEA9qAMkAVB9peuBZ2tHgy57XN06CIMebQkTHocj6CcjRAQxoKX2lVGcsDDugxoLK1UtLdKyyhGW3UZd1CZKd3Wo4U7Jew5zvLiUPHEKvSI0lq8Ia0pXkgeP8gN+uNg+O0SnRIAex/rUrt8w6Znq7SkwmXzNskQK9CnCd6IdpPuSh2qAb/TCTOZJsO+9xwK+IHVVe1mQvWV/ouC4QaYOwYNrmrsuvoOpmlkMwJa8rB23lynQ9ZVV4VtRCjKpyhsw7+YBfYkVt710mLOzlHh7ITczP+SXC6j5AmCeHbH+jEdb+3jiFzaEraepWyVgyC5gAsj9gJLoaPRQUSCVI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022105027099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGNmV1ZIV2VMSnk4Zk15d1I3UWVubktrNFZvTEIvTXpIR21PREtmNlZtNE9s?=
 =?utf-8?B?RlJPVE1QbWt2VTY1T1FlM096M1l4cEs0Z3lrb1NTQndGS1NYUFJ4YVNMSnRO?=
 =?utf-8?B?ZkJmM1ZyeHNzM3p3ZWNsR3RvRHlGcXQ5QUlXaldHRFQ0VDFJVW5OU2pMR2R4?=
 =?utf-8?B?ZllJbGRRRS9CSVp6WE41a0N2U20xRWxUcFk0bTlSZFpudmZCTEFSRmZGeHJS?=
 =?utf-8?B?UmFnSjUwZHhDaEljTGJNMUFyUDlXZkZwc1IvN3lhUGV4SG9ranJYdjcrZjll?=
 =?utf-8?B?L1ljc3M0VDk1MElzRHlRbzFmYXR6OTB5MWlsTE15TkllV0dIQWxvVXYwaEd5?=
 =?utf-8?B?d24xc2xYblVKZ2xnZnVoOWRBeTd6dkdTYjlCSHU5VmhqdmJ4NWNzZ0YyNGRI?=
 =?utf-8?B?RlNhVXYxd2hQVWNvV3ZSelU5alc4d1ZWNlM3cHlJRnJieGxvdDlHNGgyV0Jm?=
 =?utf-8?B?dWlQbnJjT0UreXh1WC9ubnVGajZ4WmlJak4vd1grYVRWd0U1K2wwZGtVMEpC?=
 =?utf-8?B?T3lWMVB3Q2xZKzk1ZUd3ak8zVnc5UXJ6ZFhOODFXV2lyUkFzbTBXeUw1NTZh?=
 =?utf-8?B?dmZkN0JUWElmQmZ5Tk9zeVMwTVh2bUE5ejJ6RUJJMG9ZazVlSENHTUhNTXNn?=
 =?utf-8?B?T2YzY0FDZlp0WWw4WlJKOC80cU9ZNkFYUWhSQ091QVlraGM5bnpUaGtsSzA1?=
 =?utf-8?B?dHpZZTF3NmdvdUJqWVlXYkNqNVdtMHg4bzB5WnUyQ09HZTBwQ1d0TEJCbjlJ?=
 =?utf-8?B?MXEyeWZuKzlPczIyamtVblFYdlo2bUkxczJXVmVsSGhYNDJ0U285WlhPbGVZ?=
 =?utf-8?B?MG5FSVJ4Z2JMaFo4b3ppSFA2L1RieklMNWtwRTJpSHdZZFJmL1c0U1ZBM3Ay?=
 =?utf-8?B?V0Y5MlVNRWIrb3dobmM1dUhxcHlmenB3ZEtUMzRDeitSRVVFeTBKbEdhRzNW?=
 =?utf-8?B?SlVqb28rSXFJcDhaYUQ1N2hQcWFMM0VXRE1icGthNkE3UWhhR0JlNXFCVFFJ?=
 =?utf-8?B?ZUx2V2VBUFJpUHpIUkhtM3FLbEljZURFMG01OVFWMG1pSFZVWlhoSUFhbncv?=
 =?utf-8?B?bVV5bEs4eHo2eVBBeTJHcjBxemVzYmtRdlpNemt6YXh3Vzg0a25nK0d1VUhQ?=
 =?utf-8?B?Z2tlNTNCTkNFUWtsYmZLRHk2NVVmQmQ2YUtoci9ZZWY3d1lzMmlKS3VTckhL?=
 =?utf-8?B?dkZ1aW84NVpyOFhQd2NoSko3MUp3YTlOd3pvTkFkUVQ5dlF5c2NBbnZGVm9v?=
 =?utf-8?B?aWF3c1IxWG4rQlNUTzhkR3B0bkZaZFFPSFRQS3UxVlhWUDJKUG96eUc1STZR?=
 =?utf-8?B?TDFNK2R2c2g5a2ZaeGlibkVyMVI1SkFDMVVzdElBdEJtcmQ3aG4wUGNNVlFt?=
 =?utf-8?B?WTZmWU8vb2NZUzI3WlJ6a3JicHpXREkraEdoWDViNzhxazkxNHIyU1FtSU9S?=
 =?utf-8?B?YnpPOGdmWTdPd0tFYVNFSnU5N1JWeklSYzlBUU1oKzFHaDBreW9BWlZESktM?=
 =?utf-8?B?RVBjR2toRXRtQVYrVWMvN0sxeDgwTUdnWDNEOGVab2lsYXZERlpJcm5VT0pC?=
 =?utf-8?B?WlZFTzRtTFBEY0lEdlZBMStTaURYb2pLYlhxaS9RN0EwRHRoRUR3VFVRQVZM?=
 =?utf-8?B?eXNacC9aU3hTUGExR1hmOENvMmZDSnZpb0RCU3RGWHd3U3lBeEJlaWFLNHB0?=
 =?utf-8?B?d0VsSDhNd05qeWxDRjVqZjFLR3gxd3FYMmcxZVlHR3MzaHUzMmRGZU8yNWdt?=
 =?utf-8?B?TWNMaU5Yb2RzTHpVcUJQK3FJdU41THNjU243OW9yZXhCeEdtd2I2dHFYd2Nz?=
 =?utf-8?B?ZVZuekpGamJXdUljV3NjcWxGcnBrVDVEUFhvbmF1cVJyRzUyUjlJRDI0dnp5?=
 =?utf-8?B?RDdrUFpFeDVkSUhvWDlZT1g2Qm5FVUx4ZXVYZks4TzMyLzRWSDVkeUhHODFl?=
 =?utf-8?B?WDEzLzBHNmZFYld2TVhReUMrRG1tc0w0RWhjd0U2MjdGaHRoc3NHMm9GU2Rw?=
 =?utf-8?B?aUNhazQ3Zk1XUnczbVpRckpQYk9DMzJIbG5BWmlUcFZIc2N0UzVQRnk4WFkw?=
 =?utf-8?B?bHlTdmdTMDhoOGdGWk1VakkzWU5td01hKzJSdEJkdmdmd1hxbU9WUXNEaW52?=
 =?utf-8?B?MVNYNlRPV1YwSEpDZU1QMGtzTUFZTUNsclVSYkxQVG9jaGw4dlpxalJXb2xW?=
 =?utf-8?B?bHZkMzFrNWpqWk9aeGJLb2kzcnY4dmtQZG50R0JrV0txVHlhNkwwMEV4Y1Vt?=
 =?utf-8?B?cHhKbzZyenl0dUpFY2t0RkhNQm95Uk9SQkZUaC9zOHhFZHM0SGZNZ3NBazhl?=
 =?utf-8?B?bmZ6UTFRMk52WU4vL2ZBaFBRUjZCYmEwL1Q0bEFoSkhER1hkUGd3end4R0RP?=
 =?utf-8?Q?Zb06oTGoz8LLQvjfsUwFkMJBPxitebVtaei1qkExaF6gZ?=
X-MS-Exchange-AntiSpam-MessageData-1: LKChHQhcuYogOQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fd26519-04a4-4eea-eaf9-08df5744c3fc
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:08:17.0935 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EK4QYEigNY6G5Mef2Ac0OL0guYRbj+rLsdgvniuNVUmG5FyTsPGObDcUfSfCZAoxINCkRdPgz+8MtOu6uN9HNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6825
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:24 PM JST, Eliot Courtney wrote:
> On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> The r000 boot protocol replaces the system-info, registry and
>> static-info RPC commands with one GMC command, GSP_INIT, whose payload
>> is an NVKV stream of key-value pairs. GSP-RM answers it once it has
>> finished starting, with the static GPU configuration.
>>
>> Nova-core has the NVKV codec and the GSP_INIT schemas. It has no code
>> that fills the request schema in from the PCI device, and no code that
>> decodes the reply into the static configuration type that the boot
>> sequence returns.
>>
>> Add the GSP_INIT command, whose variable payload is the encoded request,
>> and decode its reply into the static configuration type, so that the
>> rest of the driver reads the same configuration whichever firmware
>> reported it.
>>
>> The request carries the registry keys that the r570 registry command
>> sends, and it reports the architecture that the kernel is built for.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> [acourbot: declare `REGISTRY_ENTRIES` as const `Key`s.]
>> [acourbot: avoid double-copy in `read`.]
>> [acourbot: use `CStr` in `RegKey::new`.]
>> [acourbot: return fixed-size arrays from `GspInitResponse`.]
>> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/gsp/commands.rs     |   3 +
>>  drivers/gpu/nova-core/gsp/commands/gmc.rs | 133 +++++++++++++++++++++++=
++
>>  drivers/gpu/nova-core/gsp/fw/commands.rs  | 155 +++++++++++++++++++++++=
++++---
>>  3 files changed, 279 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-co=
re/gsp/commands.rs
>> index 91f63f704e55..b48cf30978cf 100644
>> --- a/drivers/gpu/nova-core/gsp/commands.rs
>> +++ b/drivers/gpu/nova-core/gsp/commands.rs
>> @@ -1,6 +1,9 @@
>>  // SPDX-License-Identifier: GPL-2.0
>>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION &=
 AFFILIATES. All rights reserved.
>> =20
>> +// The r570 firmware does not use GMC.
>> +#[expect(dead_code)]
>> +pub(crate) mod gmc;
>>  pub(crate) mod rpc;
>> =20
>>  use core::{
>> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nov=
a-core/gsp/commands/gmc.rs
>> new file mode 100644
>> index 000000000000..f74ada78f7ac
>> --- /dev/null
>> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
>> @@ -0,0 +1,133 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFI=
LIATES. All rights reserved.
>> +
>> +//! GMC (GPU Management Controller) API commands.
>> +
>> +use core::convert::Infallible;
>> +
>> +use kernel::{
>> +    device,
>> +    pci,
>> +    prelude::*,
>> +    time::Delta,
>> +    transmute::AsBytes, //
>> +};
>> +
>> +use crate::{
>> +    gpu::Chipset,
>> +    gsp::{
>> +        cmdq::gmc::{
>> +            CommandToGsp,
>> +            MessageFromGsp, //
>> +        },
>> +        commands::GspStaticInfo,
>> +        fw::{
>> +            commands::{
>> +                GspInitRequest,
>> +                GspInitResponseSchema, //
>> +            },
>> +            GmcCommandId, //
>> +        },
>> +        nvkv::{
>> +            Decoder,
>> +            Encodable,
>> +            Encoder,
>> +            Schema,
>> +            UnknownKeyPolicy, //
>> +        },
>> +    },
>> +    sbuffer::SBufferIter,
>> +};
>> +
>> +/// The `GSP_INIT` command, which carries the system information and re=
gistry keys to GSP-RM.
>> +///
>> +/// GSP-RM answers it with the static GPU configuration once it has fin=
ished starting.
>> +pub(crate) struct GspInit {
>> +    /// The NVKV-encoded request.
>> +    payload: KVVec<u64>,
>> +}
>> +
>> +impl GspInit {
>> +    /// Builds the request for `pdev`.
>> +    ///
>> +    /// # Errors
>> +    ///
>> +    /// - `ENOMEM` if the request or the encoder buffer cannot be alloc=
ated.
>> +    pub(crate) fn new(pdev: &pci::Device<device::Bound>, chipset: Chips=
et) -> Result<Self> {
>> +        let mut encoder =3D Encoder::new();
>> +        GspInitRequest::new(pdev, chipset)?.encode(&mut encoder)?;
>> +
>> +        Ok(Self {
>> +            payload: encoder.finish(),
>> +        })
>> +    }
>> +
>> +    /// Returns the request as the bytes that the GSP reads.
>> +    fn payload_bytes(&self) -> &[u8] {
>> +        AsBytes::as_bytes(self.payload.as_slice())
>
> Can we use zerocopy intobytes stuff here instead?

Absolutely.

>
>> +    }
>> +}
>> +
>> +impl CommandToGsp for GspInit {
>> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
>> +    /// Largest reply that the driver accepts, in bytes.
>> +    const MAX_REPLY_SIZE: u32 =3D 48 * 1024;
>
> I know this is what OpenRM uses, but for stability purposes it might be
> safer to use a larger value. I guess the largest value we can use would
> be
>
> `GSP_MSG_QUEUE_ELEMENT_SIZE_MAX - size_of::<QueueElementHeader>() - size_=
of::<GmcApiHeader>()`
>
> Perhaps as a new constant (GMC_MAX_PAYLOAD_SIZE, for example).

Added, thanks!

>
>> +    /// `GspInit` can take longer than 5 seconds to complete on some SK=
Us.
>> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);
>> +    type Command =3D ();
>> +    type Reply =3D GspStaticInfo;
>> +    type InitError =3D Infallible;
>> +
>> +    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
>> +        pin_init::init_zeroed()
>> +    }
>> +
>> +    fn variable_payload_len(&self) -> usize {
>> +        self.payload_bytes().len()
>> +    }
>> +
>> +    fn init_variable_payload(
>> +        &self,
>> +        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
>> +    ) -> Result {
>> +        dst.write_all(self.payload_bytes())
>> +    }
>> +}
>> +
>> +impl MessageFromGsp for GspStaticInfo {
>> +    type InitError =3D Error;
>> +
>> +    /// Decodes the `GSP_INIT` reply, an NVKV stream, into the static c=
onfiguration.
>> +    ///
>> +    /// # Errors
>> +    ///
>> +    /// - `EINVAL` if the payload is not a whole number of NVKV words, =
if the stream is malformed
>> +    ///   or omits a required key, or if GSP-RM reported no framebuffer=
 region.
>> +    /// - `ENOMEM` if the words or the decoded regions cannot be alloca=
ted.
>> +    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>)=
 -> Result<Self> {
>> +        let mut words =3D KVVec::new();
>> +        while !payload.is_empty() {
>> +            let mut word =3D [0u8; size_of::<u64>()];
>> +            payload.read_exact(&mut word)?;
>> +            words.push(u64::from_le_bytes(word), GFP_KERNEL)?;
>> +        }
>
> This code will probably get repeated, so some options could be adding a
> try_into_u64_vec function SBufferIter (ala flush_into_kvec), or exposing
> a len() method so we can read_exact into a preallocated KVVec<u64>.
>
> Unfortunately we can't easily let the decoder run directly on
> SBufferIter, because DecoderValue takes direct references to NVKV
> arrays, so it requires the memory to be contiguous. OTOH it may be
> better for us to quickly copy out of the command queue and return the
> lock anyway. So I think that is compatible with the direction of
> adding a kvvec<u64> readout to SBufferIter. WDYT?

Agreed, I'll include a patch adding it.

>
>> +
>> +        let decoder =3D Decoder::new(&words, UnknownKeyPolicy::Ignore);
>> +        let mut schema =3D KBox::init(GspInitResponseSchema::init(), GF=
P_KERNEL)?;
>> +        let reply =3D KBox::try_init(decoder.decode(&mut *schema)?, GFP=
_KERNEL)?;
>> +
>> +        let mut usable_fb_regions =3D KVec::new();
>> +        for region in reply.usable_fb_regions() {
>> +            usable_fb_regions.push(region, GFP_KERNEL)?;
>> +        }
>> +
>> +        Ok(GspStaticInfo {
>> +            gpu_name: reply.gpu_name(),
>> +            gpu_short_name: reply.gpu_short_name(),
>> +            gpu_gid: reply.gpu_gid(),
>> +            bar1_pde_base: reply.bar1_pde_base(),
>> +            usable_fb_regions,
>> +            total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
>> +        })
>> +    }
>> +}
>> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova=
-core/gsp/fw/commands.rs
>> index 76f8d4a75562..c7f544775ce9 100644
>> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
>> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
>> @@ -331,6 +331,25 @@ fn from(value: HostArch) -> Self {
>>      }
>>  }
>> =20
>> +impl HostArch {
>> +    /// Returns the variant that names the architecture for which this =
kernel is built.
>> +    fn host() -> Self {
>> +        if cfg!(target_arch =3D "x86_64") {
>> +            Self::X86_64
>> +        } else if cfg!(target_arch =3D "aarch64") {
>> +            Self::Aarch64
>> +        } else if cfg!(all(target_arch =3D "powerpc64", target_endian =
=3D "little")) {
>> +            Self::Ppc64le
>> +        } else if cfg!(target_arch =3D "arm") {
>> +            Self::Arm
>> +        } else if cfg!(target_arch =3D "riscv64") {
>> +            Self::Riscv64
>> +        } else {
>> +            Self::None
>> +        }
>> +    }
>> +}
>> +
>>  nvkv_encode! {
>>      /// A GSP registry entry.
>>      struct RegKey {
>> @@ -339,6 +358,18 @@ struct RegKey {
>>      }
>>  }
>> =20
>> +impl RegKey {
>> +    /// Creates a registry entry.
>> +    ///
>> +    /// GSP-RM counts the NUL terminator in the encoded name length.
>> +    const fn new(key_name: &'static CStr, key_value: u32) -> Self {
>> +        Self {
>> +            key_name: Key::new(key_name.to_bytes_with_nul()),
>> +            key_value: Key::new(key_value),
>> +        }
>> +    }
>> +}
>> +
>>  impl Encodable for KVVec<RegKey> {
>>      fn encode(&self, encoder: &mut Encoder) -> Result {
>>          for regkey in self {
>> @@ -362,10 +393,7 @@ struct VfInfo {
>> =20
>>  nvkv_encode! {
>>      /// Payload of the `GSP_INIT` command.
>> -    // TODO: expect() doesn't work here before rustc 1.97.0
>> -    // https://github.com/rust-lang/rust/pull/154377
>> -    #[allow(dead_code)]
>> -    struct GspInitRequest {
>
> Unfortunately this still causes errors on some versions of rustc. I have
> sent a prereq patch that should fix this [1].
>
> [1]: https://lore.kernel.org/all/20261204-nvkv-build-fix-v1-1-72b42a77651=
1@nvidia.com/

Now in drm-rust-next, thanks!

>
>> +    pub(crate) struct GspInitRequest {
>>          pci_device_id: Key<u32, 0x0001>,
>>          pci_sub_device_id: Key<u32, 0x0002>,
>>          pci_revision_id: Key<u32, 0x0003>,
>
> I noticed that openrm additionally sends HOST_OS_TYPE, HOST_PAGE_SIZE,
> SYS_TIMER_OFFSET_NS; and
> DEFAULT_TIMEOUT_US_{VGPU,GRAPHICS_MODE,COMPUTE_MODE} in r620. We even
> have, in timer.rs, a comment saying that it should be passed to GspInit.
> Should we be passing these values too?
>
> I see that Alok has sent one adding the default timeouts [2].
>
> We also appear to have dropped sending these which were sent in r570:
> NVGMC_SI_GPU_PHYS_ADDR
> NVGMC_SI_GPU_PHYS_FB_ADDR
> NVGMC_SI_GPU_PHYS_INST_ADDR
> NVGMC_SI_MAX_USER_VA

Added them all, it is indeed better to align with OpenRM here.

>
> [2]: https://lore.kernel.org/all/20261117061053.915254-1-alkumar@nvidia.c=
om/
>
>> @@ -406,15 +434,55 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
>>      }
>>  }
>> =20
>> +/// Registry entries that the driver sends to GSP-RM on every boot.
>> +const REGISTRY_ENTRIES: [RegKey; 3] =3D [
>> +    // Enables PCI secondary bus reset.
>> +    RegKey::new(c"RMSecBusResetEnable", 1),
>> +    // Makes GSP-RM preserve PCI configuration registers across any PCI=
 reset.
>> +    RegKey::new(c"RMForcePcieConfigSave", 1),
>> +    // Lets GSP-RM boot when the PCI device id is absent from its produ=
ct name database.
>> +    RegKey::new(c"RMDevidCheckIgnore", 1),
>> +];
>> +
>> +impl GspInitRequest {
>> +    /// Creates the request for `dev`.
>> +    ///
>> +    /// The registry keys are [`REGISTRY_ENTRIES`].
>> +    ///
>> +    /// # Errors
>> +    ///
>> +    /// - `ENOMEM` if the registry list cannot be allocated.
>> +    pub(crate) fn new(dev: &pci::Device<device::Bound>, chipset: Chipse=
t) -> Result<Self> {
>> +        let mut regkeys =3D KVVec::new();
>> +        for entry in REGISTRY_ENTRIES {
>> +            regkeys.push(entry, GFP_KERNEL)?;
>> +        }
>> +
>> +        let mirror =3D chipset.pci_config_mirror_range();
>
> openrm sends (0, 0) for this for gb100,102. It's not an error in this
> patch but let me send a follow up to fix this.
>
>> +        let device_id =3D (u32::from(dev.device_id()) << 16) | u32::fro=
m(dev.vendor_id().as_raw());
>> +        let sub_device_id =3D
>> +            (u32::from(dev.subsystem_device_id()) << 16) | u32::from(de=
v.subsystem_vendor_id());
>
> optional nit: We could define a new bitfield (could be used for both of
> these) instead of manually bitpacking. WDYT?

Yes, that's what bitfields are for so let's do that.
