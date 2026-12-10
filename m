Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681C7606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ilG8gMxf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0FB910EAB2;
	Thu, 10 Dec 2026 15:10:06 +0000 (UTC)
Received: from LO0P265CU003.outbound.protection.outlook.com
 (mail-uksouthazon11022081.outbound.protection.outlook.com [52.101.96.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C957010EAB2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:09:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nms2Wfwh/QJkgCE7XBeH7MF9C450Bb0ohlBQwRnauE8F1Mf+kchn4ONnzNmbTsfkjEeYpY6kD5BJHWY0YWZRlG7O+ayxCWZ1vCKWGP92z1hjgl2UXJpDSWp64HnF8aydGI4+wuDlnyQYK0y1s6pim3tRMIwQ+HF+xkvRnHD/vtHEtC0a9lXFzS9pf1WwkkDE4UICdXL5WK6pkV5mdGElvypWC7ig801wmqLd/sivUt6jgem/1zlFxbPJ33CMWysvBRP6s0tIa2yVV6qMFm4yknX7Wv5o423QprhcOsM2qZzMPEmBLw1ShZpHo9jl1v43fcJ8YMoxEs1eh3Y39bNqgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fGLFneczH5b1iRyw7vIZ2nyWiRyPkwBEFlq+5rLK1rc=;
 b=IwrrJ3ZBSveInMUbbruqxh+sFjyXcMRLCiNnF7ZZEqwGv4F9LxpVzsefDL9oBFHSXDmSVmwWPFB4eHK0nzzFtebUkO/vzmM3pQ0dHRY44Lx//bwBoiaslqfpFfKW5XKuz3yRfeQLzsGiwg8tYyzRcxD9bZqxIAl1VfxLFDJB5OG7pfqUc9zrWdLsHmvbC/lue+/ju789yImxok0UUmC6yrJAlTVLfKumLsuP1QooFrH5VDBXQCOj1S66CeMld/knWxPWpPJB1H/u2A6f2UKBOW9YSULk8xoxm8WCYdU9qtv0NNJl9zNn48PSmP8ZRvyib8lnf2snnD6IlTdPfJm4sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fGLFneczH5b1iRyw7vIZ2nyWiRyPkwBEFlq+5rLK1rc=;
 b=ilG8gMxfO+ffi1ctOzOgwGYDKylaY2ZImWH/mZa4J+ppxS49mrFTjrztJpJ/WulErhG4/5mJy9q5t1m2iohL3g3LMGXpFk76xYvqBW1Q4hIOxqePUmTJQHQJNv6O5kizqOJawN/07wFV3KUGxlsvOxhzxaXYK6Rh3YohCk4vhcY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB5109.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:250::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 15:09:56 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:09:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:09:51 +0000
Message-Id: <DNH5CEYIHMR6.NGPTBLSWTECV@garyguo.net>
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: drm: expose pinned registration data
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <aliceryhl@google.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <daniel.almeida@collabora.com>,
 <ojeda@kernel.org>, <boqun@kernel.org>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>, <alvin.sun@linux.dev>
X-Mailer: aerc 0.22.0
References: <20261209161032.1613851-1-dakr@kernel.org>
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
X-ClientProxiedBy: LO4P265CA0319.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:390::7) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB5109:EE_
X-MS-Office365-Filtering-Correlation-Id: 400e2ce3-6792-40bf-9951-08df56cfa453
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|10070799003|18002099003|22082099003|921020|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: CAiSsyRGt/aAwKC7t8cYs3XtY+24+XMKwD+61nW2i5ywz5qFGbcp2d7E9/wY1nkoZu6wkfye1JVE+hPJLR7rGFGJJZnFa/UIgDNOvfWak6fIkWyAjYkttS7zL1SsLJChhYn7KsmKzwt2MMllvXKkH/q7Sl9HmMQcFW/eZMOtGf5H0tmOlDx9XYGnZtcwssY6ZEa3hO7lhSWDyaOJ+XwPYnaI1hZSL+JYxFL6Li/H14kXJOkRJBGZgZuATyxfWRQ19KNBzEbE0Cu1i9+2LQmoiZThh0pgRmyCIGlWnlTrgLWzApHkuD3SUr09lACAhTGaCChEuXDEh5d1CPB31VvxRpO0IcaNSrc1p3X6/QRzV0yCQt0qy+ZTL93u6iu2NZWZvlC7pVU7C2ES/HjqP7kNnhlEBoxnAO8khofgKEh3uKoVydBxeXsqVI69Ot5BvqSTIF5PbCJRRBisYbVjDQH5rjem417A4wRu2h8iTtvg4f2g+LY5UAxm/efGZzS7Se57fvkxx128XR3+moHvLMhSfoIe+hOSPbAcqgHJ9yJJjoBy4ehLJVp6A/K9L+j87puCMxKXuwkEbPCTaWvF+3bN2IP5523XORQMpFI4t/GrWI8HtWUpiR4krmdKiSOzTInJ/YKKGRzJ0u66xShIbdGE5S1gWyhhYzgyqhn6nKHs6v/s5FJjLIusqQB5rDrJ/9/KNO7FYnqErL7V2X3ppyfOFg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(10070799003)(18002099003)(22082099003)(921020)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0ZaT3VHaVUrVkNDeW42NjUwZ2RLK2daZVFxcTN6RXpkOGpQNTNqVVY3K3cx?=
 =?utf-8?B?UXVLNk8wbkhpdSs3Z2NKSnphZHdnUzB3eTVvbW9qR2VNQU1BdUpzcWd4b3Uz?=
 =?utf-8?B?YXZDcytTQVB4c1JWSDJvcHVuSWNhMndvVUxYbFdIem1uWEdZYS90SlpDTzU0?=
 =?utf-8?B?T212S0x1b0l2bm92d0oycHVNemc1UU5MSG9tN2tEc3p3MWFBLzNtQWFQaFZ5?=
 =?utf-8?B?aFYwd1JHUjBEcG1tRlNISit1QTVkc29yQm4wRDZoMkFaVlFtRXJTc2NOZkRx?=
 =?utf-8?B?TVBPS241ZGNTNUVyZE5CK0hLRTNSQnBwUEhvdHpUQkpnYVlBWVFIY2NyVGhO?=
 =?utf-8?B?TFRvdVovZHcvZkxKUyt3ZG1jclRBS2VMd05xazBIaGZmWmJvdmZvVXJ3dEE3?=
 =?utf-8?B?V2xLd2pON3RjOTFDYmg2N0trUEZNODVubmhUVUY3aSttMWVTVmIreTBzSjkv?=
 =?utf-8?B?WDAzZ1JYSnhhOHJCUWVWVkFxb3VlQXZHYzJJa0JyQkpGZVgxT1lMa1JFSXhD?=
 =?utf-8?B?T2o1cmVNRzhGQUJWTllQNmxRbXZZS0tJSVdVOVJ1Q21La2gvZGtaV0gxdjVS?=
 =?utf-8?B?Vk5CMWFsdlY1bVpKcnBGeGxzYzVLTHJJWFNBOTlMeWF5eW5ka1ROQlBFemtV?=
 =?utf-8?B?ZFd6ZE9YSHFQUWovSTlWemFseVBNYldxMjBPVG04MmhnQlJjaHQ2V3dVYUUy?=
 =?utf-8?B?b2Q3NzBQTldFNndUWkx2Ky8rajVTWnRNY0d6TmhPVDl2d3J4a25qdTJsd016?=
 =?utf-8?B?U1lkRy93cnJkK01EdFZEc0swc0dsajdIei83bjNXcWhESGQrU04xNmhTYjNI?=
 =?utf-8?B?c2ExSk5DT0lENXpuekxEVWFyckFnNGJzQ1N6RGlWbHN1L3I3Z1BVTzI5QVpW?=
 =?utf-8?B?cW9QMEp5QU8rSjh1T3FHcVYrZjNSUkJ4eUwrV0FpVWtBdGVoTmVoWWYrMDJR?=
 =?utf-8?B?am8rSkFEUjloSWpLcnhTcXQxT1VyL0VTazQ3RTViQ05wN1pIOVlxc0I3bFo2?=
 =?utf-8?B?R0ExUUpiUnVQazl1ZUV4aEFPcFVramJkeTc4Y1FjR2J6bXRpeVZrd1Y1ZzRE?=
 =?utf-8?B?L0tXeWJ4Tlo1YXRZYzloemlCUUh6VGh1UlFrYlJMY1dnRW1HallPV1lrU0pz?=
 =?utf-8?B?aXRDU05wVWJQNTRDcWN5dnZSS0FRSkJuR0hDZGF3cnlFZ2t2dVA4TVVnZkJF?=
 =?utf-8?B?Qm9VQlJzY0hTSDdVOUtiZVpmSWtOL0l6RDBTS3c5ZnAvbzFuNUl3S1d2T0Ew?=
 =?utf-8?B?dEYwUE9OUFZiTEx3QmRRb0Y3WVQ4S0t4citqZFVmUnZtRkV1ZmdaUDJHSmJL?=
 =?utf-8?B?RUs4T3FlSkRlOFhReFZVYjhib0JDc3VnQnRyQ2Rtb0hiNUtXTGs5b2Fqb3NV?=
 =?utf-8?B?WUwvOGtaYjVaU3FZcER0T3ZlNnNmUTFVTjlvNzZrVU1TQmU3TWxhQXVTUUpL?=
 =?utf-8?B?UWhPRzNDQXdZa3VRR1hVMElIWWxWZDQybXdFdDl5bW53WXN1L05YYnVsS3pO?=
 =?utf-8?B?cExTOE9sLzUrc2p2emxjR1JWaWV1bC9KREFWN1UvNlZrZWFqakdNNlZLZlUx?=
 =?utf-8?B?TkswclVOckRmYlRWUllwQ1B5OFgxUmN5OE9LbU9Wc3M0UlBZTGIweFptQ0R6?=
 =?utf-8?B?R05mQjAxK3hZcUFsZEhqaDRwc1hCdVA1QzB3NVFUekoraUVNeFI3a1NYejJt?=
 =?utf-8?B?MU1JWHR3OHh3dERnYWFicVBSVkUwalU0bVF1cjBybmZ2VzlwbXg1bXROYy9E?=
 =?utf-8?B?WUxXaGRKR28zRUtGQmhKOVhRcDVXOE80c2QzUDhyT3B3R3pWRGpLaUt6YXBo?=
 =?utf-8?B?aHVMYStMWFpTcjVkNVZYOXpsdlhyOWJVREFwc3VweCs3cHhud0hVQjZnUjA2?=
 =?utf-8?B?U0dsQlpqekVCWTZ3V0J5MWZ2MmR3VlhIa0FoaG1wS3dtYm9YMHFDWXVVMnVm?=
 =?utf-8?B?Y3Q3eU5zRkJhUG53TUpwZUw2VXRmUDE5Q1BSRlAxRWdhdHpwcmRreDlJZUFX?=
 =?utf-8?B?c21oMEQ1QnVldGRnVmloTk9aSkNOZXF0N2h1U0s4WEN3WXhObzVkazVEeWVu?=
 =?utf-8?B?ejRHalBjV05OVHRZcm9WSU9DNnV2VGNnc2ZwUlJyZGZHdjVWbXVXQnVScytt?=
 =?utf-8?B?VkFIZVJ0RkNJNWpocTdleHMrSHFlQnNEa05vWjVBODVJWEJOOGFaaURjc29l?=
 =?utf-8?B?QnIrdmhkUW8zbDBzL294NUVaUmJSaENvY0FObTN5NXU2RS9DcktaZEsxMFVM?=
 =?utf-8?B?SUtzSVQ5UFV5WFh0THp2TjlaQWFOeklHY2NubXVORTE0Y3ZzRndjQ2k1UzM0?=
 =?utf-8?B?VHVrUHBrYW9DL2tTaHplbE9QTDVpWnlpQ2hYbHdqaXFxWXU5K3NqUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 400e2ce3-6792-40bf-9951-08df56cfa453
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:09:52.6494 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y/wPVuyL/VBwGlkrmDCyxOgFR9kuhkbktidHgUw82ytG8172+jnDFcO3Ku394oyjO5LJg7c9u9oXXo+1TLy8YA==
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 9, 2026 at 4:10 PM GMT, Danilo Krummrich wrote:
> DriverFile::open() receives an ordinary shared reference to registration
> data, so drivers cannot use pin-init's with_project_ref() to project
> self-referential fields together and preserve their lifetime
> relationships.
>=20
> Registration structurally pins its data from initialization until the
> data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
> through registration_data_with() and DriverFile::open().
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/drm/nova/file.rs |  2 +-
>  drivers/gpu/drm/tyr/file.rs  |  2 +-
>  rust/kernel/drm/device.rs    | 18 +++++++++++++-----
>  rust/kernel/drm/file.rs      |  2 +-
>  rust/kernel/drm/gem/shmem.rs |  2 +-
>  rust/kernel/drm/ioctl.rs     |  2 +-
>  6 files changed, 18 insertions(+), 10 deletions(-)

