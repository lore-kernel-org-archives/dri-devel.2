Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B01606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ffCovOKT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D8F1112877;
	Thu,  3 Dec 2026 12:23:16 +0000 (UTC)
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazon11022086.outbound.protection.outlook.com [52.101.101.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBE2B10E065
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:23:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=salQXSHqkRZZr6d1umZGNn7TI5PP2f3ehfVyQfFxr85IvCkgphdv0oMsd83OQBbAw4P7TxArjqPUOkfznWwQdfXgpziniDYuXJBH7TiDbV/7zdpH96dnVx45Qu9yr3AhhO2zDXAl9jZh19jiHvY4MfLTKknbiihYGthgtSmwCevBr6EYa0sW1GER9TulZXxxoxXFBGjD6Op5JtP3yTQG/0yo8zApo+XavuXQXWfq8715JtK38ntJghUjeif+7szO/6P77AUlyOOl0+qgmCtCOBA3pr3+D2zZcX9C6HCn+ToC4AlOHgCpffj4nwnZnZPtCgUaoIOou8x0262k11FGNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yw1zvN1O75r3oXZIpAFA2sQ1ysB3S8mJqLYxikoPqp4=;
 b=u5YjEUXzIn+l1ZLsQPGWIcIBugbcMbJbsOrPxk30ZFgbGMA9ISGB8gMgUroP0Mec5e8U2X4buppvzdhkI2RZD/TyKQv7yKnZutainmJ1xLTchiENrph9Ozw6O3LB0hmVBGjwpQHkkzmcyUZ7da4fz8nrst9hiEikNhN6uaTIcSibKd4I/j7n3PsLNPT5WZ9b2dK67zhlwrzsI3cVoGJVciqbbqC6/JyVtJX8/nDd8X5KVHDPq9WSgoPPy+Mc0A386qYABCOSsyd5VAa2OzDVeMIhxJh9jduraU7i+pqqOP5vOWoKMfie6BIP0kPVrYiVWZ3pfBfcpVqNgaS+kz587g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yw1zvN1O75r3oXZIpAFA2sQ1ysB3S8mJqLYxikoPqp4=;
 b=ffCovOKT71TZoQd2grmE+7qxY2fWS9JwZoXcvBBrYKmKpf8VeO9zgJekc7fiOCiNPZUgpB1vhoPzccTNsumLsJg3oY/8NUCM7JQbPyzosA49HGmwScuDjXYoT+MrOeHpW7/YhxeVPeImvCCCLjBbxEc/AXwwZXA9pGsXe2KvaCk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB813118.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:800::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:23:06 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:23:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:23:04 +0000
Message-Id: <DNB3EWLBG25M.17CGH4D50AZ9F@garyguo.net>
Cc: <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] drm/tyr: clarify resource lifetime names
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <aliceryhl@google.com>,
 <daniel.almeida@collabora.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <lossin@kernel.org>, <gary@garyguo.net>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <bjorn3_gh@protonmail.com>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>
X-Mailer: aerc 0.22.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-2-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-2-dakr@kernel.org>
X-ClientProxiedBy: LO4P265CA0202.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:318::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO8P265MB813118:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e65dcdd-93eb-493e-536e-08df51382ed7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|376014|23010399003|366016|1800799024|4143699003|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261021123027099003|261102123227099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: ni2UjfLk3Td8PYnKCCiOoc1DHtmkZwnyus2/MXebloNSl2sEJZ0I8rQYoexAYc6mEYAhGVxbTao5LKp1GX7OmrygAqnGXn36iPppusQ78WFz/VZKgW9rgPnPbNb3hMmIbh3wqPM00MpVXma2KnaO3XVfu+LUP62tvunT+0B5WeZblK80CtzGkfl5UEVfxXoYo+WuYriU+uWNq90GgZ6tUvxmpYvdjNcpyVIuxIgIcN3k8VT2JEbm2THk8kKr6wYABno+eBed1bQkxO2iGw4Kec7vhDUFx/Sqt0whskgiqJJ5CycGK0NeB2Nv6EbdvdZYv6xiRn+NSIghw+mBYRxjp1vQUjDKyPjt42y96FZPeAwtE+KMysxw6csRzeU99dMr/EWTZjdI6Pf6rXWmMw0Q/L4PoGNrcy37CjBGsvtsRLEfM/v2rAxDtZqbFYJhVI44lBngItgpjISWwlgz2PZzhjIIFfvYZcwAmF4CbZyz1VF65n13Rui7OEhFuWkzqLLmocwcI3rpiELtkqAHOQ9lBHyXhQQllkQO2PoU5rOBPWr3dHQYHs6y26+xQpJ2ZTdQ+LHkEB56DOFNTiy/VKFPD4/aDsgdxZSWO8x8dReRZUxpaDsGH5n9o6LssD3ytKFmePyvW8AtrnzkylfhPu2AOePo4MLs5C+KlDbFNcRGmcfiUGH4iIc4paGmfGK1Trji5fnAgboN+3ao4FLBoI6nMQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXR2SHJTL2xoejZSOGZZT1cvWkd1UG5EUEFqcndtWnhwS1pHUkQvaFM3dFBM?=
 =?utf-8?B?UTRsendvY21TaVlHUWVVNDYwUzlISnYzZGRyVHQ3QnFWYXVPbmVXMGVsTmV0?=
 =?utf-8?B?OHpCdGFQUnEvVEwybmpxMStTejNERFg5QVZMK3h0S2FJY2xndmw5NngwbjE0?=
 =?utf-8?B?aHlqR3l5dENucHEwSHlFVHQ1aXlQVVhUd3hqVkNuYVF2eFJqcXRvSWFjVUtv?=
 =?utf-8?B?RWFtMFBxcEhCWkFubGFmcndaQWhKM0VTeXNUTThuSkozYUtKaDdrRHRIdDNC?=
 =?utf-8?B?RHdvMUdLcEpCcXFXQUdzZWJza2pLeENKMndOam5xRkhjb3FEblFvaFBBNkxz?=
 =?utf-8?B?VEpmMFFDcERCZXVnbzBpK2V4ZEZCM21VQXkrZGQ0Q0dRbS9IbGtlM0JvSjhF?=
 =?utf-8?B?TVIrZ3ZhbWtxMUtNbnRvTGp0MzlkWXVXOGdtdjNpd2wzNkV1WjlhUlVmZklE?=
 =?utf-8?B?S00vREVYRVJyeTBxMkJMd2lJZFdQYy9WdUlmK29RMFFCWXVZZTM0c3JJcFN0?=
 =?utf-8?B?cmxPUW5IYm1BSk9MYkkyOEUxUWsrUGZIY3VFRTh5bmFzM0pIUWJLSGZXbDJS?=
 =?utf-8?B?UkxRSCs0a0NsNUlWM3ZCYzBoVzdKU1dIUithc3FSTmFSc0xZSWRFaEc3WU8r?=
 =?utf-8?B?Y1RaTXYzbzI5eGxsb1lOYk9OU1BmZEIvVVhJdS9LcW9GenkxWjcraVZXN3Jk?=
 =?utf-8?B?dnpidEl3Vm14bmpqTzk0UHdrdENUZTVQcjd1d2RQNkNZazRQMzMrZXRtTmRW?=
 =?utf-8?B?NFR0OTlSa3BhdFdPYk1zNXhFZFUyV3pzZUZzbGpnM3dPVERQZDZNdEgyVnpL?=
 =?utf-8?B?U016OWhFRWRUTXgwb0IwM1N2RGlmVmlpVjhvcURidmZuUnkvdWlwZ3p2L21B?=
 =?utf-8?B?REg2RHNHZ0ZVRkt0cjdPWHc4N0lVQUEyM0VJOHN2K2FERTVrUzZxR1F5a0l2?=
 =?utf-8?B?b0VsL2huQkpZWUhUcWpveWU0NmhNNllMQTVMclVuQXp3UHlYQ2JOdGY0Uk9s?=
 =?utf-8?B?c2hvaTVnZkRJRnNvcW9Ib1NKSUM5bDcvTEZBc05vNHBEbUhQRis2eWdqSHFH?=
 =?utf-8?B?Zk11am1lRDJqTVF1cGZsSDNGVTdIWE1iT281YkQxZEJOWDFBUVl4dWZNbExJ?=
 =?utf-8?B?Ui9TYWlvN1ZYUXJWZXVEcHVCL1ZaSFRtdjJFRFV4U1hubDk0ZmRYM1o5c0d2?=
 =?utf-8?B?QTB2TDFRRklDSE9BcXFNdndqa1oyWGlBbjlQbkNYekx4RTJudnVRcW1FTDVt?=
 =?utf-8?B?NWpJcWtuWjNpSWpDR2thaFc2U0lvMzRRcUtiSDJlVFVyZmVsVC81Y3JEYnRk?=
 =?utf-8?B?aHRBNkl1anUwNWswWFlGUTRZS05lT096NHdjd0NKRnlnTnBnVGpROW91bDVZ?=
 =?utf-8?B?dCtzckxDZjVic2E0UDhadTJOM0dOVmZHSXU0RWhiVEg3aHlZK0hkV1JwVUk3?=
 =?utf-8?B?VDBYRXdkQjBKRFN5TUlzWitrY1FLcXlXM05jbWpMdkN4SVZsaFZTRDQvbHR1?=
 =?utf-8?B?VEYyQ2dRUDNHc3ZNRDhZQndpUWprNVpyc01JZ2JiZ2dMR3krenhaUGJxS2Fs?=
 =?utf-8?B?SHJsa0pNNTZnWWNuemY2VXE5dVdMaGZkZXVPTlBCQ1EzMHJjd2Q5RXNDTzRZ?=
 =?utf-8?B?ZldlOVdINWdDRHNKQ3Q3eDlaS0ozTjk2RFA0UlV4aEkzVEo2WVNQWVVzS1Z0?=
 =?utf-8?B?N2Z0c2p2dXJhSFZpTmdCYno3R010U0NsNldtb2RMUDRVUUVEV0hGdzY3dW5G?=
 =?utf-8?B?eDdlTGFvMnVRY0lzckhRVzU5djNaTC9nejU4dEREV1RsU1k4QVpCMzR5WVkx?=
 =?utf-8?B?cmtzRDVBV0w0bnlDOGNoanpxU3dhV2xNZ3V3OVpydXBCOTRTVTNoMHNiNS81?=
 =?utf-8?B?TGorTWNINFJ6NEZOTTRvU0ZlTldCd0w0UStlNlZxVFMyRU5zMzZocm5HbG5z?=
 =?utf-8?B?ODNGRzFyMEducVZDNGlTNjBrb1lMOHhUNndRWUs0clMzRmpDSHJ2T0hMZmZE?=
 =?utf-8?B?MGtWZjg4WDlMNzB6QlMzcmhkZmpWUVl0djJCcnNkTVpXc0Q2UlhYV21URDVC?=
 =?utf-8?B?UjIySEJzVlplN3Z2cU1qWDdDNW1oZkdtM0ZYaXFiVmNUWHl0M2grNEZ6V0Z6?=
 =?utf-8?B?eFk1TmhPeEQ3dTFRRW5KQUE0bFFzSTdLNzhMYTNHcmlnN0kyZFpoa2x4bWlB?=
 =?utf-8?B?ZS8zRDdrVXlsYkdLZGhGSmNIQzlwWDVaaVVla1RZaTk0bzBvY2lkb0Z6bUhj?=
 =?utf-8?B?d2tVOFpWcmZCODh3cXJLRWRERm1SZ2xIMDZzbzFPUU82M3l1R1VMWll6VUJw?=
 =?utf-8?B?Um1YQTZGeno5UWV0ZkxQTlJOcWF6VTdubEk1ZFlIcUloYndXMldZdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e65dcdd-93eb-493e-536e-08df51382ed7
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:23:05.8143 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zyztLAx9Rs9tn90CQDxjE6NqeigJO8BsTKmehJ+mvryUPIX1prOfgVxzS+/IiBVZqVXxQvcr6MgsWxFUCGS5Nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB813118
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

On Mon Nov 30, 2026 at 11:19 PM GMT, Danilo Krummrich wrote:
> Use generic names for covariant lifetime parameters and 'res for
> invariant device resource lifetimes throughout Tyr's firmware, buffer,
> VM and MMU code.
>=20
> Apply this convention consistently in preparation for introducing
> additional borrow lifetimes with self-referential pin-init.
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/drm/tyr/fw.rs                | 26 +++----
>  drivers/gpu/drm/tyr/gem.rs               |  8 +-
>  drivers/gpu/drm/tyr/mmu.rs               | 24 +++---
>  drivers/gpu/drm/tyr/mmu/address_space.rs | 44 +++++------
>  drivers/gpu/drm/tyr/vm.rs                | 96 ++++++++++++------------
>  5 files changed, 99 insertions(+), 99 deletions(-)

