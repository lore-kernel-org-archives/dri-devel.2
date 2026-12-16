Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AD7606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EDv43EE4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5574A112482;
	Wed, 16 Dec 2026 07:40:36 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012053.outbound.protection.outlook.com
 [40.93.195.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D98B9112482;
 Wed, 16 Dec 2026 07:40:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sh47ICGmyymdO6+5tkGU7HX4iwBg4K2c32UQ6bQuFvLwA8yvCRBTkO4XWrAydsaNE1O9gzc2vqZACQ4HjGhzRfenxUXuhaHHFTr3Da+NZ5UR37iNkLrYupmimoJNtkjmiQC94LQ5xUtZUzqPPKiKLrkM8DaqB/lCirC4BeKeS0FmpmW65HDsAJdmldUA4JSacfdsntsCUIYrWXf37lMT2rHI05zke506sfqIrdW/m0rumEbLHpZYvEEmcmCvqoHh5n7gxqaElLXLAOsgd5kHDMHDcfLUKIDHmA62TDgcCuMDu4BtxDHQHvurGtmH7NFx//vPP/MsYh3O2cvjD8st2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8fY/oDcKJ4mLPCIaWMsecYjhcQ0gmyrqss4iawwfYtU=;
 b=q9w7wsc/rvBZ78v3E+tAOTsyhe40G28WNkev+plfBVbj0Pz1yWzfGhHtdWl8POb1sDj3WOEoqZm73v2dnPUwv4kJ0GckoVR+eIdq9fmSwPfnwRuxI4SDS9xE5QErVi0jGXYlTAX7IVcN7wHXxFy6a/rK45h/cbMu35TsziPs84+iYeZmy6dg+ie5Y3O0hqJD1YCfls/wWBHeDb13kNIz53Wt/iTG+AFuoV1Z63k+7l2S6tCLZf+z3WTADWFZb8zv9OUHyzSt/dTyCNBfyLzGbQGQ3tX3PwxVzej1v3tipLh1JaGMhWKnNwNnEV4UTNwaG/MpmblodwCYe3pDomntSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8fY/oDcKJ4mLPCIaWMsecYjhcQ0gmyrqss4iawwfYtU=;
 b=EDv43EE4SD9nooKKoiB2tO/03JIOKF3C9EZvsQMzauVPbLNV0lfa0j+y4aEq/YFHHWVncHbyWycDVLv5Of1XBVLWlVukOIEtRjTZw1OLljLW+J0JSwqXB7D5YNiwwutRqErhCPMOrQ3YhHMWwrGcqXDvzwy7fakZ5Pi0YD/mb3S4rWSka/4vrceokZSuQJaNZIuvnWoJyHZsn4ZtLEvFO8y1gqYZVT46CR/djB1bVTe0QxI40RBRGY+fwmGI1nx8dY1N7HmvHJ0GuUjvYrvM4AgIG3AxUHdplA4jKbLxb9uiBAYBK01ynQ/ngz/Wn8anYU/QbdxSiWdKForhNEUJcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by DM4PR12MB6184.namprd12.prod.outlook.com (2603:10b6:8:a6::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.18; Wed, 16 Dec 2026 07:40:22 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 07:40:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:40:18 +0900
Message-Id: <DNLZJH1A73VY.1VHPM1MM7FBHC@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 14/17] gpu: nova-core: switch to the r000 GSP firmware
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-14-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-14-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TYCP301CA0015.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::17) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|DM4PR12MB6184:EE_
X-MS-Office365-Filtering-Correlation-Id: e21abc5f-4284-464c-a552-08df5b47d6ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|23010399003|366016|7416014|18002099003|22082099003|6133799003|921020|5023799004|4143699003|11063799006|261102123227099003|56012099006|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003|261022105027099003|261022115727099003|261022075727099003|261026121527099003|261022113327099003|3023799007|10067099003;
X-Microsoft-Antispam-Message-Info: 8tGG2Lo6AOLeJ9BcAK332Xpj8FgaMLM392GUgk065DUngrr4XSCnCdk8xZa1wfawYrZubiG8rVcGvByODEHhONUUDZjiPQAeiO8QC6CcbEJ/dsWuefh1vCu6Bvuz5WayshEQy7T82kMWQqHBlze5jOpkN6XMjgBh+D1J8QUhnYWUrUdiYj9XTbTdSFU6CIgEeM+iLv0t2Q+GV9prGsUacVpYqdV9TfELLeb7vS1mzYd1JAbXRk2K3Y2VmFbhHeDUCrldtb8JQcjx7vMDaaTwFlepwj9dYEP78hAJGzthPs2hpzj9g/LrE0p39j+TJ51q8KBqL/Xhxc2Od9/3mESHeOMeyS/fNPguxfc6LOiG1nOd6jBMhrA2tzc6mgkb3gHDWPjBPa8BQmlPe70stSH+PqHCVLR7pOCCkVgyvq/sJri2PE/xc72JX+3vX0yIHOWFBkRvF4LppBrbFdeggBW1zgxL+6oKyz2paIUj9mWNLQd8VpVposMwzDF8A9kh3h4BsgQSKlxisqa7ssmkbH7MUKh0Q1NTwnJVS93a+iWhtXg2E7OonoqJsRpnC6HFhNvk56So67GRkafolwD72Qr/xwELs0fHXJdyqyA1JrUNeiROud4hqw2szxPXJ7zb7e5G0plOpkRGfETRhwKvFeRxoRP+PYv2VMESZ+QW4oTJ398etajVrpZfklhAMP7A/isH+aZm17/EWb/NX7yaUMSsZg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(23010399003)(366016)(7416014)(18002099003)(22082099003)(6133799003)(921020)(5023799004)(4143699003)(11063799006)(261102123227099003)(56012099006)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261022105027099003)(261022115727099003)(261022075727099003)(261026121527099003)(261022113327099003)(3023799007)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWQvQjNIVEhVa3FxT2RTemZaa2xkYmdRZ0VjU01mWDZVa1JIcXJCS1BISEVv?=
 =?utf-8?B?cEQzRFBreVJMRmx2d1hzRXljUXJ1V25Qc3pVeGNHVUZjU2hTOGZZclJEekkv?=
 =?utf-8?B?VG9TVXM1eFQybHFnUXI1ZEFOMHRlT2dtbnYxVkxFM0hzR044di9hU3RpTmcx?=
 =?utf-8?B?YjE5SDFzSTJ1Snp1c3NoaVBaWjhhRnFOaUlZeDNpM1FmazNIVEdhOHJjdWRN?=
 =?utf-8?B?b2FrcXBrV1dpd0ZJRjlyZFlKOWsvcmdrRWVIKzJSdlJHU3Biek5PNmVEVFds?=
 =?utf-8?B?VTNjRzhURXdqNHVXakY1WUIvK0pkaHVLempsQzJ0TFNrdnh1MEZrYTZRZXI5?=
 =?utf-8?B?bjB6aSt6Qmk1RU96V0VGQnlXaU55d215cXBOaUc0QmkwTVdITEhoMEVkME44?=
 =?utf-8?B?Q211VW92SnRpUnA1Q2Zra0xvSWJXdzIwZWdsMHdZV3Vjd0d3cms4WVM3MVFC?=
 =?utf-8?B?RzFIa3JPOFhNK2IyZWNxQUlJSHBHd2hOSmxXWTY3ZmozWmlpZ3cxcUpDZzdw?=
 =?utf-8?B?OFJ0cTNyaE01RzlPQlpjU20xbUVkTVo2dENiOVJxTGhack9ZbUYwZVRDRmR2?=
 =?utf-8?B?UERyS0xBL24vWUVSakxKZmxWdFBpSTJsaVcxV2dscWUvb2hTZnpwUENRVVhJ?=
 =?utf-8?B?RFV3US9hbkdvVjVWU25WcFhlRjFQWjFpcmVlQ0dqS1RORkJiWkV0L1JLQ0gw?=
 =?utf-8?B?NFE3MGtlV1pBK0lzNHNVbVh1ckorR2tVMEovMTI2U1Q0QmlsUUQ0UW15eTMy?=
 =?utf-8?B?UHBJOVRNdGpVVVJhZkNHTFoxQjNzd0xpaVJ5MVg0cEIyN09WQ0dnMmg4eHFa?=
 =?utf-8?B?SzRpZ21PSWltWkt1QzRZZnJmUmpzYVlCN0cyT3VKd3Q0YkR3WGF1U0M3dGk0?=
 =?utf-8?B?SWdJNnlTZUVIVjNwdWFYZ0o2aWMwS0RXWUN3S2FyT0U5VmJCa0RrVzAveFZl?=
 =?utf-8?B?TXpILzlUMjZSZElNSmRIQjhYUW9YUGM5eERCaEFsd0Zhd1dOcUxJRXBkZlZl?=
 =?utf-8?B?SDVIT3gzd2V1TzBaMElrYkVEeVI2cWtQNXFVaXk0T1V5U2xGaUp1QnlVb05J?=
 =?utf-8?B?anB2L3pGMVd3WGtjRWZZN29mUk4xZmhXY2Q5OXJTVzFzR0NYY0NXSkNTTVhh?=
 =?utf-8?B?VzhRRlgwMG1maTI4WmxFNkpjcGhTZi91aUs5NHJFbVVqbVV1eEFJMGxGVGVs?=
 =?utf-8?B?V1lpMkdSeTRmbEQxQjdaSzVFb1F0ZEhxOVNJbEh0eVl2RGNpY21zSUlieDUv?=
 =?utf-8?B?VjF2Z2lGamVtT2RrYWJtQzdqbUV6Q2p1QWFaWTlaZEdKeGgxM29HZzcxa2tZ?=
 =?utf-8?B?dWVZYkowQS81bGxIQWJWYS9iY3JJaWt1REo1VW9PeXZCS2xVQVZkcFN4eFBh?=
 =?utf-8?B?Tmp6anpuSWFuSmF3SUJHcXlyZTR0enZIZzh6bHkwMktWeXNJbmZ3R1U3Y1ZJ?=
 =?utf-8?B?Q2gydm1BWVFmV1YvOTMzT0hlckozMVlIblN0NHpKeXRJdG00bWFFcXlqMmNl?=
 =?utf-8?B?Ym81WUt5L3Q5WDgvQmRWS0pKRXg2cHhCK0x1MThKSk1mVDBNYVVXUEptdlpi?=
 =?utf-8?B?L3I0Q1VPenVHUkFlZTVlalhvM2lBaW9hT3ZUYU9iNHlUdXA0a0FtYUtPNVp5?=
 =?utf-8?B?T20ySnhGRzZDNzVtVWpyWFI2OVIyMjZXNSt6aWl4VDJVaGZIckN3a1M1Rzdw?=
 =?utf-8?B?eDRCSElIbldIZnFPb2ptc3NvT3QyeFJJZWFnN2lFWTFoNWZxa3VzRDlWRmJa?=
 =?utf-8?B?TnV2dGNTM2xvUVYvb3NCU1NFVVVMd0JDY2s4Z2N3cTlhZDVscDl5NHJKc3Bs?=
 =?utf-8?B?bFcwS3p0ZTJQV2dqWWh6WHhWY0hoZ1VBOGVlTkdFK0h6Y3ZHUHlnc0c1SE1S?=
 =?utf-8?B?UzhBRmZIWFdyUnVwai9BQzU4ZWhJTCsxcUpTbmVlVk8rdkdPc0dyQnhDWVcr?=
 =?utf-8?B?S1hURXI1ZmFCUWk5ZU1FRzZITWlaNzFWeGtUdlRBbjFmRzU3YktrblUvM09S?=
 =?utf-8?B?TU15eUhueHRpNit4RGovekFTemRYclIySHU4TVRLeDNJUlpUejhsVzEvTWxC?=
 =?utf-8?B?Q2dYR0c5RVhWNURLTVI0Y2kzV0s0Y1ZYcEo3RWZPZCtSL3I2YWY4Z0Z1amI3?=
 =?utf-8?B?aGhVOUIrZlRJWGhTd0thUi8xY05KZldrT3VWdWxqVmppWG5vcUtrMHdFNUp0?=
 =?utf-8?B?cDZDaE5ZV0ErUXhqb2toVTFGalk0aGpmUWo2RjE5ZWUxNmh4MGlRb2lYRUpM?=
 =?utf-8?B?Mmt6U29qTjMzdlFTTmRqUlZuYnlxa2NCVldSNXJGZEhXQ0E3QmFDMFdHNHpx?=
 =?utf-8?B?QVVsKys3L0l6RHN0VHBPL1I4MzRleG96V01MRTFUQlM1b2NaemNwNXJVN09Z?=
 =?utf-8?Q?MHOO+SzOLZGQGyfthnKi9+Wm436oU1lmM7R0rx0uJo3Bf?=
X-MS-Exchange-AntiSpam-MessageData-1: vAz27qhgsmt3Tg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e21abc5f-4284-464c-a552-08df5b47d6ab
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:40:21.4980 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fxwlsNLxIGuTBtWHC7XTxaTyeSHlcCS4YQTQRVo05761BNZZsdfue6HmUfToONQPSASlU+V18pqxGyAmfMUKhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6184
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 GSP firmware is not compatible with the r570 firmware that
> nova-core boots:
>
> * Every queue element opens with the r000 queue element header, and the
>   queue pointers are in BAR0 registers, where r570 keeps them in shared
>   memory.
>
> * The GSP_INIT and GSP_SUSPEND commands replace the four RPC commands
>   that the r570 boot and shutdown paths send, and the reply to GSP_INIT
>   replaces the init-done event.
>
> * Load-and-execute GMC events replace the command sequences that the
>   r570 GSP-RM sends for the GSP sequencer to run.
>
> * GSP-RM requires two more buffers at boot: the ucodes image and the
>   state monitor buffer.
>
> The driver loads one firmware, so a driver that handles some of these
> differences and not the others boots neither firmware.
>
> Switch the bindings, the message queue, the boot sequence and the
> shutdown path to r000 together. Mark the post-boot HAL hook and r570 RPC
> commands module as dead code until follow-up patches delete them.
>
> Keep the RPC send and reply paths, and mark them as dead code. The
> driver sends no RPC command, but the r000 GSP-RM still accepts RPC
> commands once it is up.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [acourbot: deslop and split.]
> [acourbot: zero the driver's queue pointer registers on cmdq construction=
.]
> [acourbot: do not drop unread GSP messages when the ring is full.]
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

[...]

> @@ -82,14 +85,27 @@ pub(crate) fn boot(
> =20
>          dev_dbg!(pdev, "RISC-V active? {}\n", gsp_falcon.is_riscv_active=
(),);
> =20
> -        hal.post_boot(&self, ctx, &gsp_fw)?;
> -
> -        // Wait until GSP is fully initialized.
> -        commands::rpc::wait_gsp_init_done(&self.cmdq)?;
> -
> +        // GSP-RM answers `GSP_INIT` once it has finished starting, whic=
h includes the
> +        // load-and-execute events that it raises along the way.
> +        let libos_dma_address =3D self.libos.dma_address();

I must have missed this in an earlier review but I think we should pass
&Coherent here instead of DmaAddress. I'll do this in a follow-up.

> +        let bootloader_app_version =3D gsp_fw.bootloader.app_version;
>          let static_info =3D self
>              .cmdq
> -            .send_rpc_command(commands::rpc::GetGspStaticInfo)?;
> +            .send_gmc_command(
> +                GspInit::new(
> +                    pdev,
> +                    chipset,
> +                    ctx.timer.sys_timer_offset_ns,
> +                    ctx.vgpu.state(),
> +                )?,
> +                |event| {
> +                    ctx.handle_load_exec_event(libos_dma_address, bootlo=
ader_app_version, event)
> +                },
> +            )?
> +            .map_err(|status| {
> +                dev_err!(dev, "GSP_INIT failed with status {:#x}\n", sta=
tus);
> +                EIO
> +            })?;
> =20
>          Ok(super::BootResult {
>              unload_bundle: unload_guard.dismiss().1,
> @@ -103,8 +119,8 @@ fn shutdown_gsp(
>          gsp_falcon: &Falcon<'_, Gsp>,
>          mode: PowerStateLevel,
>      ) -> Result {
> -        // Command to shut the GSP down.
> -        cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> +        // Command to shut the GSP down. GSP-RM does not answer it.
> +        cmdq.send_gmc_command_no_wait(GspSuspend::new(mode))?;
> =20
>          // Remains `true` as long as `cmdq.drain()` succeeds.
>          let mut drain_ok =3D true;
> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index a2358f7224af..b4b36db3c21d 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
> @@ -1,12 +1,12 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & =
AFFILIATES. All rights reserved.
> =20
> -// The transport header of the r570 firmware carries no message type, so=
 nothing can produce or
> -// consume a GMC message before the switch to r000. Until then the modul=
e is built as dead code.
> -#[expect(dead_code)]
>  pub(super) mod gmc;
> +#[expect(dead_code)]
>  pub(super) mod rpc;
> =20
> +use core::cell::Cell;
> +
>  use kernel::{
>      device,
>      dma::{
> @@ -25,10 +25,8 @@
>      prelude::*,
>      sync::{
>          barrier::{
> -            dma_mb,
> -            Full,
> -            Read,
> -            Write, //
> +            mb,
> +            Full, //
>          },
>          Mutex, //
>      },
> @@ -45,38 +43,43 @@
> =20
>  use pin_init::pin_init_scope;
> =20
> +use zerocopy::FromBytes as _;
> +
>  use crate::{
>      driver::Bar0,
>      gsp::{
>          fw::{
> -            GspMsgElement,
> -            MsgqRxHeader,
>              MsgqTxHeader,
> +            QueueElementHeader,
>              GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
>          },
>          PteArray,
>          GSP_PAGE_SHIFT,
>          GSP_PAGE_SIZE, //
>      },
> -    sbuffer::SBufferIter, //
> +    mctp::NvdmType,
>  };
> =20
>  use super::regs;
> =20
>  /// Marker type representing the absence of a reply for a command. Comma=
nds using this as their
> -/// reply type are sent using [`Cmdq::send_rpc_command_no_wait`].
> +/// reply type are sent using [`Cmdq::send_gmc_command_no_wait`] or
> +/// [`Cmdq::send_rpc_command_no_wait`].
>  pub(crate) struct NoReply;
> =20
>  /// Trait implemented by types that can be sent as a single command queu=
e element.
>  ///
> -/// The command queue allocates `size()` bytes after the `GspMsgElement`=
 header and calls `write()`
> -/// to fill them.
> +/// The command queue allocates `size()` bytes after the [`QueueElementH=
eader`] and calls `write()`
> +/// to fill them with the message header and the message.
>  trait CommandElement {
> -    /// Size in bytes of the element, not including the `GspMsgElement` =
header.
> +    /// NVDM type that the queue element header announces for this kind =
of message.

It's a little hard to follow this kind of comment since it has a
"inanimate object performs action on something" type structure. Could
you rephrase slightly and if possible fix up any others you notice?

[...]

> diff --git a/drivers/gpu/nova-core/gsp/hal.rs b/drivers/gpu/nova-core/gsp=
/hal.rs
> index a0117d6d16a2..caf249f37445 100644
> --- a/drivers/gpu/nova-core/gsp/hal.rs
> +++ b/drivers/gpu/nova-core/gsp/hal.rs
> @@ -46,6 +46,7 @@ fn boot<'gpu>(
>      ///
>      /// This method is called by the GSP boot code after the GSP is conf=
irmed to be running, and
>      /// after the initialization commands have been pushed onto its queu=
e.
> +    #[expect(dead_code)]
>      fn post_boot(
>          &self,
>          _gsp: &Gsp<'_>,

I think this breaks on rustc 1.85 with CONFIG_WERROR=3Dy, so might need to
use `allow` here.

Otherwise,

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

