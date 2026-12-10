Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7C8606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=HBGWyuo+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F4C210E8FF;
	Thu, 10 Dec 2026 15:09:03 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021117.outbound.protection.outlook.com [52.101.95.117])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D58C710E8FF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:08:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ipk1i344PNfWp6jQA5lFtI3kcCrNP5GZAI1DicbwREhqzjsS9BpH5sNs+k7uRzG6OcBJvNIhbsqhW78RmyFNrxOLZsEj8dXUV/OW6uKb8q6IeCGrJjGkaWLX+8GEy+dPBT+8veX6yenlIjjQnuiEyNsxKgOxLrI6VqrXpTarswUL73jJmZvn2a01CzXBgh44ytzHtJvUHh7ykEFleLlamp1xsdazAipvfgR8bOCwiSAE8W28v9rl3+MyaSQOkzoi0bv7xGr2NBGCpsB8NMurOxW1W0HkvBNw+fmQuifpWa1LwzfqzNveuZBQV71CKWIfgyzpmXB11Y3d/Wzsp+2Vwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGAxJH9Yf7johzPDGjTc/pWLdiPdrb54omfenp7sfYU=;
 b=tuCnDegClleuc9wKcALjAw9B8uvI1P52NhqfG+lTScqpDPhuF4rd/fKbFmf/h061cWM/mO+V5LQjeDfWco+J1RvZMWjR0sGJCOvrux8DPPQEgcTq8wDrvakpWEQeGz1LbqD5qXmUpRZs0MazQCWHrF5wb5wtAS798CJ3rz7d5Wo2Kf0L6AzEbj41gfOjpQTCzvxby5UWMtctB8vq7BeqX7xYuYU6kfcaC9LSpEgowapsgj+oNxPpOpwkixE7/K97wUfmeQ/DKLXQvJ3wbtsk9nNG+UEI2u8rD6ZpDqNPAyAjEWb7vFCNxoTdwSqmtwPEpP7u8zCd6Px2Ci2YKXKvJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iGAxJH9Yf7johzPDGjTc/pWLdiPdrb54omfenp7sfYU=;
 b=HBGWyuo+xfWkRH18V1BS5fGBAdQq8rIFHfqoTlyWAasx7SgKHfNnYfzyvdv7tMFDbkA+DdMXYzl6jzqVZ7/qzJJ1dasuKwBxw0+BBUTNnG+AqAMHLeJBIsHpY+dYJOXi8Ecl5K0OaWeu+04TRwFguc98MgY2aF66qMlqcbjAfiU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB5109.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:250::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 15:08:55 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:08:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:08:53 +0000
Message-Id: <DNH5BOA6V8ZI.8EJ9YD9H4F0W@garyguo.net>
Cc: "Daniel Almeida" <daniel.almeida@collabora.com>, "Boqun Feng"
 <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <driver-core@lists.linux.dev>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
From: "Gary Guo" <gary@garyguo.net>
To: "Gary Guo" <gary@garyguo.net>, "Alice Ryhl" <aliceryhl@google.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
 <DNH5A8FI7BK7.334NPS8DS17NI@garyguo.net>
In-Reply-To: <DNH5A8FI7BK7.334NPS8DS17NI@garyguo.net>
X-ClientProxiedBy: LO4P123CA0186.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a4::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB5109:EE_
X-MS-Office365-Filtering-Correlation-Id: cf875609-6466-4a4c-7add-08df56cf81a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|10070799003|18002099003|22082099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: sniZDTkL3dwxkyq79f2WDvY3CrzEy3lXPls0B9bRpvYHbtyEmQtxxMjnvfh0x3VvUN/1dAOF2FPcoSEnwno3y31t8PReab9KqCt5uspp7X6WDWHrNFEQoszE2ZAKkg6AaBFhXC+6VFUV0ThWqh9dEbZJW9W3rjxukS0Ddsj8EkcwhuRHey5QAmkQKdT/pCH5W6u9hRYOSLcp9MbPL4R6f8cvI/o1h0sI1lx94AQRzqOS1WiO+yq9Dr4wMJDulZMlJXmgczvuq9JTCfv93Cox7/Zwa7RDqY2dGwBg9ntuaFH8q1FCPP649jiukh3AoMyu15Jzckd+60onevYpaAJy6le1JbtRlGlnIs59uCU2IcwCv+fR/XUyowBhgrzcMUIqPua6TwvxBW/qNGUVdv6shKxm7VLr8C3XW5k3MxiGZU0FygxgvXhFFF18jOhC0Up3v1NN4t+9RU0+xoegFrG2b2/JmvzAh3JE1nEBmIOULodm7HKhwk2Xj7uAKH/sOUoth3WouCs3h/izhXCrQqCQGT3Hp8VuDyLnUfC/Una0a5XNiEgmHK7ieB1IdTSG3rJCt8Tw2f64xslIspIokUgAhhrtKNufq9kK+owfZGSUyMFloxZ6Zyoagg5KLg0pCO4zGkCU/TDt3IEOkHeChFIypkuci2JllEGfV/A2AQLDruE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(10070799003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Yk9LV3QwQjFHR0pMdWwvZTJ3QzB3aDBxNHFzLzVLSGQySU1Fc0ZIQnlrb1pT?=
 =?utf-8?B?UHpod3JkSEk5bHBxNCt5Vm1ld20wdEFKNDdoRWZuZERqOHlyMkh5MEh5Z0Fs?=
 =?utf-8?B?V1NRcWVxa0ZDTTJkUCsxbUFXMjBtcnM2UVI2TnpXZjdvUGFMVXRpYWVWYThZ?=
 =?utf-8?B?K09BaHVqRklyOHlKYllrU1ZwZnFOWm5kOVBpWHNpa0JUNzM4WE9HTkE2NHdl?=
 =?utf-8?B?VFQ2M25wdUhqNDV1czZ3cWVZd2ZUWU5LSW95czhSSjIxWFpUeFF0dkdYVllS?=
 =?utf-8?B?dW9VM3E3b1VzYUZ4czEzSEViQzB4WEJka01nZEpVVERtdFYvTlhMNUZMNWtR?=
 =?utf-8?B?RDF1SVdJRU43UXcxVVhnSVlMYmJnWWxyTHh2VGJHbVI5SnZvblBKK1FqRnhD?=
 =?utf-8?B?RDdZZ2pxUU9xVDdFQUtFSndDdlpYWWRKb01WaUtGZ0k3azhoUS96SjFlYitt?=
 =?utf-8?B?R1d1aE9EcURleWo1Y0J2NjNQazFEdjBaSENuTSsvTGxhK3JWTlkzSEZ0U3NR?=
 =?utf-8?B?ZEFRemFDaUNQd2grc1dtbVNBdXEvSytZNTdLMU1xTThBaUtrNlpsbmw5eDU3?=
 =?utf-8?B?L0ZTeWk2elJLZC9Jem4rZmV0WXF3eEFVZFRsWHVrbUdWUzJQcys1WmdZcGgz?=
 =?utf-8?B?MVhZMXNjQ2N0S1ZVc1d6ZVRtY1F5WlR2MHEzUVdPYzdjTmc4RVlxck5vREhJ?=
 =?utf-8?B?ZzBDeWR1WUx3VlB5czN2eVZOUGFGZ1h6MkN4ZmU3M1k3WG1uL0lMRU9VUGJP?=
 =?utf-8?B?NitoeSswdG5wc2o2RGRpVlpZbStOcVJzSW9UU0NLOUhmZE1mWGN3enh1cEIy?=
 =?utf-8?B?WHpkS1Y2SCtTQkJJTmU1dVV1K3RLS2wrRzNwamZrS2lPSTQzUGFOK2RaLzc1?=
 =?utf-8?B?aWcrMXpFS1JpR05oajZSblZFY09HNGpTNWNtVUVmdldhSmE0MUR2UjJoTWpq?=
 =?utf-8?B?YmFkZ2paMzV3anQ5dkVoQVE1T0Z0QU9wM1B5aDAzK1MrRjZ2R2hoUzhRNDF5?=
 =?utf-8?B?RG9PSHJnQTZPdFBRdVB4dld5MnluOXNVSm1mNmxCRTVUVXZHM2pyQ3hkZFFK?=
 =?utf-8?B?TFg3cnZRSEpZc2o0K2h4bjhNRjlzbm9HZDk5VW1rbjdsSGNEWDZndDBsRUhT?=
 =?utf-8?B?a1BGam51NkxIanJPektLRWFHS0dXT3V3MFVMdmNPZjF4Z0orblo3RitNM2xh?=
 =?utf-8?B?cTR0VGFFaXRoaFM3cFR1clBwcWoyaWs5ZlgrOUpBQmUvay9PQlFyQ0gzcEp5?=
 =?utf-8?B?M3ROMGIvNDJ0dzhROUJuaWtTbHdMWVg0VlBHejBlZ1pRa05aVFArdDFuTVBR?=
 =?utf-8?B?UFluVzVqY05SemxqK2lVSndmV3daUllFWStHdmZ0eUozei9kM0lEUlJHWDA5?=
 =?utf-8?B?L0pvTnZZeWNyMGg4RE5kZkh4TFExa3VHUGJ3ZElxbVVmZ24zQ1JrRDFaN3dn?=
 =?utf-8?B?VjBGTmYyaTJlYkxEcmZ3WU9nM0NOM2llRkxJbFZrTFdGQUhUTEgySTg1TlI5?=
 =?utf-8?B?U3MwY2RFYy9BMDkyR0FzS3hBQVFUSU52b2FCbHB1aWdLd1ZoVHJXMWFRSWFy?=
 =?utf-8?B?ZGIwN2o4YVlxMHFGd1lpL29wZEVvUFJnTUdENEp6YUVQcWVrdlN3TUM5SFpJ?=
 =?utf-8?B?L1BVUXhVdWp0SmlmRzNQcXV4UlBseDUvN3FmWEIzQmw3cFFHRENiTitQY0tN?=
 =?utf-8?B?bVNoMHR2WEQ3R3NyT2ljU3BLZVJuL1FMdEMvNFMzQitFRHR3bVp1T1BaU1Bk?=
 =?utf-8?B?OXVKZzZ2RC9mTWQ3NmRHZmJKYlRBWWt4cHg5eFE0N3NxcW51cW9jdEFERzRI?=
 =?utf-8?B?R3ZLbWhOUkszSmZMSlVNVTNtaHQwYjdEUnNCRWVQdkxndGJwRjIwQVRRL0xq?=
 =?utf-8?B?N0ttOUdrSXBHMmt5K2E0WlhtaExxZUxJU2RvZFNjWU1qVzlpYkY1SVBEV01B?=
 =?utf-8?B?dXVHZU1hQmtQNFYyWE5QSnE5anhqRzZYMUg5ZW42aTN0MlVDMlNDYm52UDZy?=
 =?utf-8?B?ZlN0OWFjaFhTemxzS3lQOTdXKzYyOEFpdENsL0NPeXI0UjNNK0FDT3dUK3hO?=
 =?utf-8?B?SWtZSVd6V05JbmgrSEpQNkFOS3ZDUkxPaVR4NEJyZHBjWkRsbG5PTG80T3pQ?=
 =?utf-8?B?V01nNHRvc2c1ZjVpTGxBcU15ejNnTlNFbDFjOFluTDkvMzhWdUNOUWRmQ2Fa?=
 =?utf-8?B?MEdwOW5FbTlIR3NLWjE3QkFsVE02clJITUdqYzlGa2lKR0V3ZHROR3p0R2VJ?=
 =?utf-8?B?djlDMll6YkZJRGdxYmw2d1p5RzBSZFhLNVpBRDdHM3pQUEtUdXNHT2lzV0hW?=
 =?utf-8?B?NTVpNWlNNE84ZXB2SWlHamF5U3crMTFUN2IyS21MMndsOUY1S2t6QT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: cf875609-6466-4a4c-7add-08df56cf81a9
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:08:54.4440 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YhjT9zXf0V4oq4PKxoySFaJ6XST+DzBVCKfLpfiIcAd4DHq033gy1jEi7NEL7EN+ltlXoN+PJM2PyfYuVdCQ2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB5109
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 3:07 PM GMT, Gary Guo wrote:
> On Thu Dec 10, 2026 at 2:30 PM GMT, Alice Ryhl wrote:
>> On 32-bit ARM with Rust 1.85.0 and CLIPPY=3D1, building Tyr with
>> CONFIG_DRM_TYR=3Dy fails to link with an undefined reference to
>> rust_build_error in AddressSpaceManager::as_start_update().
>>=20
>>     ld.lld: error: undefined symbol: rust_build_error
>>     >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/addres=
s_space.rs:0)
>>     >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_spac=
e::AddressSpaceManager>::as_start_update) in archive vmlinux.a
>>=20
>> In most other cases where bounds-checks have failed in this
>> manner, it was because the index came from the caller, so if the
>> function is not marked #[inline(always)] and doesn't get inlined, the
>> bounds check is not optimized out. But this isn't the case for
>> as_start_update(), as the relevant bounds check occurs within the
>> function, rather than in the caller.
>>=20
>> For some reason, marking as_start_update() with #[inline(always)] seems
>> to fix it anyway, but as far as I can tell, this is a matter of ordering
>> of optimization passes and seems quite fragile.
>>=20
>> However, a much more direct fix is to add the bounds information that
>> the compiler needs to optimize this out as an unchecked assertion. Thus,
>> add a call to assert_unchecked() to RegisterArrayLoc::offset().
>
> Make sense to tell compiler the information close to where it's turned in=
to
> actual offset.

Having said that, we should actually make CLIPPY to just do a check and sto=
p
influencing the codegen. It disabling certain optimization is causing too m=
any
troubles...

Best,
Gary

