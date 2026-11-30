Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E23606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=E5MztUn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8987E10E030;
	Mon, 30 Nov 2026 13:12:14 +0000 (UTC)
Received: from LO3P265CU004.outbound.protection.outlook.com
 (mail-uksouthazon11020131.outbound.protection.outlook.com [52.101.196.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0344710E030
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:12:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TDSY3yRXAwGwXR7i1X9YliJw1J950BSAQkTuaPd781pYgNr8d1vyRXYdUR4BwhTOWuBiOBs4HKP4Pd+D3wrjjgoh22f8Pbx2IbY1C5609jImni7/WUGDcXM8AhLFVPkj07V2z/DVhkEW5n4wVeE2v/EF8jaC4B/F3Fs6prGAFZwmHX9P2+vQ+airN9gjrLOdf1KQ8MGiku+yIe28jGqxMSDL4TVTtkmECECxzOYnvNKFiDo2UihbFyRUUp9PlvhN9nU/AXZOk4ksm4b/IFN1IZ4DbkMmDBD0Xc5HwTdT7O9GhlMqmCYNUX+lPixCg/yBVS+3IIIjt9wdNN7K9J62QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RS+CIMTQLTII30eZLFeHT7kgTYPSRIInQY8PqTJ3oFE=;
 b=C23PMqPJbJJ196vtQVZ8WXKTxZ3HWWAahqVhlPME2A3xGmkg03minHbM5OCK1PAaaaaXYMNhxKhchTbhTud5JsjjO6VLL3/kz8LBgGpo0AlUJ0Fih688vW94C38mppjbGu06DMcY4XMhms7lei3Qi8qW35R8O+lIK4ENESz8JKtlY0NMWHmD6YZ+Dmv1NWlQTCCtmWKR2ismlx4Ztk57WivlpXvpAg1NHjUrw/uHk9dxUXVqwpIfdv5FhRXffEAKNMtMomi2lEabcrGUXzt1eJFQWgbAolmjy8FdO9WTqMkdlWgZRjIj4CxfALbqV0unKPSUOZu1GcQqcWS+9immRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RS+CIMTQLTII30eZLFeHT7kgTYPSRIInQY8PqTJ3oFE=;
 b=E5MztUn4mvXn4TH+n3ldixf/SVVZkaylRRbFk8kw1ftayIg8PE2DuPAYi1UyG+AzIBnA3I2EpH+YY44PBnpRPIvVMfLoOWHZkhvEEnhvU4DJhvi/L5/hwwuwUOSdLcJboiDpXigVjz48rk8YF29l+22PCaB8Dz3+CTU8UV6hMt0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO7P265MB7799.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:410::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:12:06 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:12:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 13:12:04 +0000
Message-Id: <DN8KKS8IR9CU.3T4CQMHJE2TBX@garyguo.net>
Subject: Re: [PATCH 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com>
 <20261127-nova-gsp-dbd-v1-3-0fb5f7c2ce63@nvidia.com>
In-Reply-To: <20261127-nova-gsp-dbd-v1-3-0fb5f7c2ce63@nvidia.com>
X-ClientProxiedBy: LN2PEPF000202DC.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::599) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO7P265MB7799:EE_
X-MS-Office365-Filtering-Correlation-Id: 2df6d659-6d08-4d27-cf82-08df4ee387ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|366016|23010399003|1800799024|4143699003|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: UcnCkDNPYzcXHMlNoAEqMTNYKPZzXn4ZgyEslaLVquMLx/TgCZgPF+xfguj0Borf4GdDgSnCQA/nIB9qOFO6Z8Fxfe+pnZon6XhQol2NrM+T32lIgNoskEf4+MYfhyuHC6NZ6aiobo2O6Ku7q0BSntLS//BiEZ2u5jvR1bgfwEFiJ0XBTNIg59guGdK67AEfqB+5A2vTy3BEoOALcEC3ncRdUSimN43YKNsPtJcX3y3sXkdu64eEXJd/xurHBvyfKtn1WelqMFbVglIm/obUBlF891WOawhCFXTTrcWOefByrHtHsKjdv9Q0REb3ZvyINISlesOTAhennG/S8qi/Bl2kJT7QVfPtvKh20GLMTfpA2Gp1ascc4Uv5NQjkqEGZ+zpIFc7cPwgmNo+zDKvl/eeSMcoP2+QcRIrt6MIQde4WLM9Ztn9u2c0ivlPYaTHSVWgGQL6evuAY68xv1oayUS9YKYKULAuJ1c2DAUjLX1GykXT6XuG8GHq+Wm8j5WFHEni4YbTwEDGe0kPhpMaToS3pUH90HGNN5+9gdp0So0wBKPin1xnTMWIt40zTtdN32dmcCsLACtiJCwliuvnhemOql3a3KZz++bT8m1bAogg/qQvGFMfSIsVc1YtvP3B5PMorZKBxUkfVZ07VMMS6AVBJjuNQXH5oqaUkxzyxfG+5xp6LQtBwwMM9uscE7fHi6nToZWF5uj616sU7+HNNCA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(366016)(23010399003)(1800799024)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YnVMbTc1UlJpeHlvQTd1cFQ5aU00WnRTbERLN1UvbDY1Q0ltdm9vQ29NTWxk?=
 =?utf-8?B?MTloWDhUOHlxT0oydEJVWmxBZ1ZPUitsclJJbHBqTmttVTZ1OVdtRlMxTXpO?=
 =?utf-8?B?aENHeWEvUktXaE1QL3NUd2twSnlqaG1IN3BnUkFTY21sMmhuUDN6Si92dnJI?=
 =?utf-8?B?Zno4Q1VIenNrOTUrU1NtZUJydzlYVVRWUURuUmxoZ3QyeGxzZVB4Q3JUUklJ?=
 =?utf-8?B?TEU0SlZDRmYvU21waVRFYndvRnJBR0lNamVPSEVXeC9WZHVIN0FZZDN3cFpP?=
 =?utf-8?B?WWRFMWdubjFtcEZnTVBIaEozYmdLcEVucm5ySmloeENHNHJpQ1hlM2hPakFo?=
 =?utf-8?B?RTFicUs5WVFaQnpud2hEUTE5c0MzTHJNak8xbnFhU1MxazE0Q2Y1VHdabDlY?=
 =?utf-8?B?b1hzWEwxYWV5VEpnTXhxeXNVRzkvSERBTlFxZVVVR3lVamF3VmhwUGZFbjdI?=
 =?utf-8?B?WUJaSHVjRjg2Z3hZNmdwVk8rSlhXbkU4UzN6dWRVOXhKLzN2aWptSVFUSmVi?=
 =?utf-8?B?QjlibXp5L01tTFU0ak42QjYwVzRGSzBuRE5zTVdrbVd4UkpDZGp5Ykh6ajNH?=
 =?utf-8?B?amNlMXVKK0pTQm10c2RsUzZWMnZqYUFUR051Q010eWtOc2M3dG40RGdITE1V?=
 =?utf-8?B?cDRzQnlRSDl5RVFwYURrbExiQkkzQkdUQzg5R3NjQ0VIZ3JIL0h4ZHFUU1VT?=
 =?utf-8?B?b0FKT2o0WWNQb2V0YU8xWTY3MXhUOW51bStqSGdaNlpYZzYrdWFRTGZoeWtD?=
 =?utf-8?B?TjFVVW9KaTAxeXZ4QjN6SmhFcS9qaWpLbHpNekpzYnpJckJYVDdEVk9kcTlO?=
 =?utf-8?B?N3I4NCtJTzUyZUM1a3FLbWZreHVnWU85T0hQTHFjT01nYmJTeXA5YzJLTTZv?=
 =?utf-8?B?b3JER2UzTWZHeXR4SjBxQnBmNlZZaWU0d2VaMjZ1M1hVbStySjQ2QUIyR2Nm?=
 =?utf-8?B?RXRtNng5eEZJNTJuejA1a3g1R1hTd3VNWU9tSFlaWTJyVm96NUpjRHI1MDl3?=
 =?utf-8?B?VmEyQyt1RFBxeXhmQ29NeDIxYzk5NmtUNkt1UTNYNEZVTTNqellUdDFNQW4z?=
 =?utf-8?B?VEhqaFlod3NQQVl5UTBqQ1REM1NNS1diMHdFWU5STVZsWFhhWkliVm5YRDZG?=
 =?utf-8?B?ckJGbGpzRi9sOHVJSVYrMUczVjJUQU5FaHJhN2RoMC93QlFWM0c3anM1UEJs?=
 =?utf-8?B?N1FEeU1hSDRKcXpnZmdpcGx0bEpHaTZtellreERVRjUyUS9HTldyamhkRWht?=
 =?utf-8?B?amFWZnR1VTVkd3hkOEdTZER6S0FmcUpOZEhubG5rdk5UYkFrNzNMYzJnOUtw?=
 =?utf-8?B?OVhMUXFYZDhsdktydFBVc09rbmtnMnlxd2hSbEpZTEpDQUxubDFIbHpCSElw?=
 =?utf-8?B?aDRyMi9ObXR6dTk5ZVpMS2VzSEJVQ1F4aWorT1AwazlRVklGQkxQZUdSYlBj?=
 =?utf-8?B?L2ZwMVJiR21QOWUxOUFHMW15cFVUendQKzUyMW1WajFuYzA0S3N6bWhuU00r?=
 =?utf-8?B?RFRodU85WFlzVHdvMkZtcy9iNGxtN3FLZW53QmVLeUY2S2Z6N2NZU1l6NnV6?=
 =?utf-8?B?TkxmRFlyZlNTSEhuUXVyNXNhQTFiSWpjUVBrS3VBbW41VmFYMVA5R2F0T0RO?=
 =?utf-8?B?ejBDLzdFd1FsUW1veEJrMzlXb2I4ajFhRkphK1o1RkhnMmlsVkNObDg2NGMx?=
 =?utf-8?B?QXZjdTdPVUlOV2o3TjhnWmJxUjY5L0NjWER3RWIxMzA3Z0xyc3dwSmp0d2FV?=
 =?utf-8?B?MkhtZmhQU3hIaitrMlp4aXlDZ0N3SWJjNnBZdWlLNWNrUitzQnVzMUtvYS9l?=
 =?utf-8?B?WEZsU1FUVUwyWXZRZG10MlV6UGR2UnBpakxsUFQxRU5Cc2xBUXhtTW1peXFk?=
 =?utf-8?B?Q0dxR1hCS3dnS1ZMemsxVm1NTDBVeHBFQVpSWTBrQjNoWm1wbjhCczFHSkpH?=
 =?utf-8?B?S1lHejR3L1lRc2NrTUxKTzNKV0R1N3RvYm1aekpJVXU1cmRPNDdoWUE1Zmh2?=
 =?utf-8?B?MThvUEJyMHhRbzBqeFZOV3Q3MkJ2ei91d01Hbm11T2x5djhsaE1RTEQxc3dl?=
 =?utf-8?B?bDRST0hrQyt4bzdSVW1kdmNlaHpLWXNuV0VFUHR5N0R4WmlVSFVrM1lxVjNE?=
 =?utf-8?B?UnM3T0IrSlZTUkVVNDFpSkpJT1loWENEcnMvT1AzUk9SR2NkWlFPZ0I3NXNW?=
 =?utf-8?B?TnlhYjBIWkU1cHpOLzlCN1BYTEQvT1RCSXFuc055cFR2TGk4bkUrRTJSWTM1?=
 =?utf-8?B?L0h1QlpVc2lXY2ZmaUovRzd5RjIxQkdOUEtBcGNSRGZKYVgxZlV0SjJ5N1Bw?=
 =?utf-8?B?QUpuOVAxQUlWU3lhcU5pOHZmSVl3VUozbmhibDJnTHFxSFJ0UEFIUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 2df6d659-6d08-4d27-cf82-08df4ee387ef
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:12:05.7503 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WBwpVULTnowrYYLneg0JSHnPtPFA3W35UkMVTTYtKRFmP6hDOtPvYnPq+L27/Wn40sUNBokKi1wiKcBfRQBkzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7799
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 11:46 AM GMT, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Open RM sends the PCI location of the GPU to GSP-RM as one word, which
> gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
> number in bits 15:8 and the device number in bits 7:0.
>
> Nova-core's system-info command sends the PCI device ID in that word
> instead: the bus number, the device number and the function number, with
> no domain. The two words are equal only for a GPU at device 0, function
> 0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
> else.
>
> Send the domain, the bus number and the device number instead, in the
> layout that Open RM uses.
>
> Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 30 ++++++++++++++++++++++++++=
+++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 37b89e62387f..a1a5e0d5569e 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -88,7 +88,7 @@ pub(crate) fn init<'a>(
>              gpuPhysAddr: dev.resource_start(0)?,
>              gpuPhysFbAddr: dev.resource_start(1)?,
>              gpuPhysInstAddr: dev.resource_start(3)?,
> -            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
> +            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
> =20
>              // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems w=
rong because
>              // TASK_SIZE is per-task. That's probably a design issue in =
GSP-RM though.
> @@ -377,6 +377,34 @@ struct GspInitRequest {
>      }
>  }
> =20
> +bitfield! {
> +    /// A GPU's PCI location as GSP-RM reads it: the domain, the bus num=
ber and the device number.

nit: the latter part of this line can probably be moved down to be in the s=
ame
paragraph of "function".

Or it can be omitted completely, given this info is already available in th=
e
name and also the bitfeidl definition.

Best,
Gary

> +    ///
> +    /// The function is omitted on purpose.
> +    struct DomainBusDevice(u64) {
> +        /// PCI domain number.
> +        63:32 domain;
> +        /// PCI bus number.
> +        15:8 bus;
> +        /// PCI device number.
> +        ///
> +        /// Note: this field is larger than the equivalent one in [`pci:=
:Bdf`]. This follows OpenRM.
> +        7:0 device;
> +    }
> +}
> +
> +impl DomainBusDevice {
> +    /// Returns the PCI location of `dev`.
> +    fn new(dev: &pci::Device<device::Bound>) -> Self {
> +        let dev_id =3D dev.dev_id();
> +
> +        Self::zeroed()
> +            .with_domain(dev.domain_nr())
> +            .with_bus(u8::from(dev_id.bus()))
> +            .with_device(u8::from(dev_id.device()))
> +    }
> +}
> +
>  // Decode:
> =20
>  // Should decode with UnknownKeyPolicy::Ignore.


