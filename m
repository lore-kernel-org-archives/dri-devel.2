Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAF5606A6BF
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I5jBQIKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7FEB10E080;
	Fri,  4 Dec 2026 04:27:54 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010032.outbound.protection.outlook.com [52.101.61.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4478210E080;
 Fri,  4 Dec 2026 04:27:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qBWLaPR5khfZIBsyxXCc7zbfH9A2m6fsaAwXr+AySwMRAh50fxAS8T1t2NswLvjS/kSls0E6AhzB22OJ0EV6qGYpthjYBOxE9CXZ2WiIUGd5r151OhpAc3RNY50V59B7LWmKAPslRIabbbNC2KsMJc2V+CC8eqtGe7B2y1ftFJrE9SdLIY/p5lCgxpjkKqJvObecXXYXWmmzKBM284o3hYY9dOZiaidTITlODyqVf4vdTMKeNdPK4YDsfyOUID+ofnbbjQ5OYDXij3p91Cmb90snTFHtDoUgpbWRJQp49zv6LN6VDDQGIkoSHdP3Af6vREn/16MEZsoLE/z0xaDDHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Cfyfx2kCYUHp+NDY4v+PjnZaJJuF/nvMsT7RIs+ktc=;
 b=Y0J+rqmP/4FXBl7Wx6auyg+sDHN8ari1iqjq1q0wIaps0A1QovJ27/4vI3oXHMhMlYh34z+Xie9FBUJ0jDJTlnZ141yqpecBOwAgSJ5yojqU2tLzZB51a9YNe3naP3Qy8UZd+IdAyj9BsUQWNYILWdvFYNcB0EebdjsjiVVWbgjlADeAB4EKWb77OWj7AnZso95xiz6OyVV+mhnqH0UC+OUt7tEEDe1+nM8+vOCJou4Lri7qzARekMGygYoKW0zBYS9jkdQuehpxkky9K7ExUbdeapBiI8+Kw5Tf1Wrxzt8vk4RzbBprslfemnH+3y1lFH+/Q7gfkz5i3kka1QeT0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Cfyfx2kCYUHp+NDY4v+PjnZaJJuF/nvMsT7RIs+ktc=;
 b=I5jBQIKmgTogTU9HCax/lC/khSkZcp+zMQASHEY547CwMfF5Psl8Cs0v/IIX0Zos7jiIgRM1eDkWdPNDtETeHYO+xZu/MnoznA0qCZXM2uQDcVpClC8rUq2mkb5FU5MPegx6yRZZny17QqmQyf6/5JItCVcSyIQ/5UmF63X9lRIK+hqvtwIX6OcwPWa9RIQMnX3KfQ0tbbmj0RM9S1N3MEJcY6NU89isa0mruoGKo4OYm4nE79MLZHCXED/gzEgQUv2SRt5PIexBYDFTOUHt/pQqRTmU/MDY0goydKxGJ4KOO0ud3+t5bCjiYUG5bxcjjL2tjY2aie4Gs+KZ4udNcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA3PR12MB307772.namprd12.prod.outlook.com (2603:10b6:806:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:27:45 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:27:45 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:27:42 +0900
Message-Id: <DNBNXHAZ36PC.2AD5OX7OZFH4T@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 15/15] gpu: nova-core: firmware: delete the r570 bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-15-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-15-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TY4P286CA0136.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::13) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA3PR12MB307772:EE_
X-MS-Office365-Filtering-Correlation-Id: d1bfdd16-5731-4349-db5a-08df51bef1d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|23010399003|366016|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: imZQT2JZcedfa6iFd09H75Dc9/J4cr/ILCH3XTMXhoWWQXdENAM43Ge0GzK5K3Ve7OCwfftSCm+ri6DHf5C3GC20gN+OQvxSVsmhBP4kis7BPSso/2zsxQm3slGEKGx2oh0nADezpYtDYmDppSbsmz4gnKfqXNhfVhnDvxx0B00tdYolBxpQQQpKMTeGLH4hbAK5yBQlHMnrdNYRJ7jp3bgnba2bScGR0wIgFcUviEpIi46LY9/RXkGpqu8+c1R6vNNxwHtSlt6UeAe9D/7Tqdk/UgZb65fodUpK8YphJiWYSrPvdpT9oVCnQVOgTRgWCibi/TmrqN60RkCG40aIEDP4t8fSFAnVwYoiOYSDfleY9rPeacjiV0Gi5cI7O4NAKRLZle8EnNry+R1qJHbCEummDSCssYwh6dlVe1Qpk5P5lYQ6Mqb+jfXzfU049c7t10WUNOPm8NgUCPjU98WyXSZc3mg351bgKQY1jX/0Mhll+AOr1T6Szl3pWuW/IwZkrmBw1wj3RELguQqb4lWkN0nwgoOfmlaBS+cA9EP7TEdviUd1Ua9fZdilBaqHfQtLWLIYEgIKRMlSefdCSalWcaAIJTssRPtPc2vmXGJY8eJBOUPaUvlVqxenOOh+JGX7I/nnmWyndxYg91vW/mzqmmbvv2k7qZqyci3XC2m8D4yocHkBoPZ+EtBk4PKMwN0015iIaj1+oELQPOgohB2bfQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bkhWQ2hEWml4T09GZ3pCY3RlVGN6aXgweWhMcHVkWmlGRlpGc3RlRmM3eTBt?=
 =?utf-8?B?dVFmbDJQbUxlckRQQVFWWWIxenVveTdxejNqSU1QWFZBcnhFZ2IzcHAzK3ha?=
 =?utf-8?B?K3BHYU1EdjNQQUgrK011UHFEcHA5NlJjOXdiMVExdFlVa2FDa0FRWHBGQmZ1?=
 =?utf-8?B?cXp5ZWpZQ2gxb1FVVkhhQ0k5L1VtQ0xCZ0ZVdm5vMXZEdmt6QWR2aHJnZXhh?=
 =?utf-8?B?NVhmS1BlR1phUzRRQitNQ2xPTEdsWkV6aXhlRjAvaklyaWY5eVd2R3pXbGRX?=
 =?utf-8?B?WW5SeFZ3cys3Q25IU0lDcUZuaEdCUGM5cmk1Y3lUWWQ0Zm4vNDJXVkhjTXk0?=
 =?utf-8?B?eGhKL1ZqdjJsNVB5WDlzaUh6eHdGVGpRTmlsa0NsOGl3RXdWQXdaakVIZ2FW?=
 =?utf-8?B?aFpFamRiWHMvNmRTenU0Y1Bod2R0bnZPR204eEY1TTNOWVRWMFdNanE3TjNp?=
 =?utf-8?B?MlkwY20rVmdobkFvUGErSElYN0NnVnhzQURaT3R6a2FCazJMMUR5NW1UdGFI?=
 =?utf-8?B?QWp1T0NsUStvNzZwVmNkemxJTGIxZndXQ2JkYmJnNHhLK3ZKVzNkSmNmSENL?=
 =?utf-8?B?NURuTHZlL1orMC9PenRGZGovN0NnM0VnYWYwZDcweHRVTHYyNXV4VlVNUmJa?=
 =?utf-8?B?RUhmV1JndTZtTy9Ma1dJSExiM2p1cVhyVzZicGcvT2RFdWp1SGxjV0Z4MUZy?=
 =?utf-8?B?Ym9RaTU1czVpSkQ0b0JrTXAvKytnUko5L1VocEJmNkliQjUwVkltYXA3OGk3?=
 =?utf-8?B?NldxQzY4ODVnWlM0OUtWdlRyV09pWWYrdDJaeEplWmdUTXpBTG1BbTFESnNm?=
 =?utf-8?B?a3ZBREwzUmMrMVgzN3J2L0owbGx6YUI3RFJUVW53MXJUcFFnVTd6ZVJBTlBW?=
 =?utf-8?B?MGYvR3R1RURnWTJNbDhxb21jdmE2M3YrVkcyeG5oT2o0a25XR3lYTXZ5dFlV?=
 =?utf-8?B?VFNkZ3pyUnI2WXlNU09DR01jNEZtbmYxQVk1bWFXOFpSanZlSW5LOUNEWjFy?=
 =?utf-8?B?MTVNa0JLdTdWbmxtNG9QeTlNWnFrQ2Z2VWVJb2ZXVVBBdmdyL252a2NHNzda?=
 =?utf-8?B?bGdpRjdxcmdKRHFmQjVHUTJ2TVB2WWkzTHRpcW9rejhYZTdlMXlCbWJqY2VS?=
 =?utf-8?B?Z2tzTGtoS2ErajJRbE1EOEs1NUFlaFp3VHI5cmwwRkQ0enVXQ3JBbDRhdS9w?=
 =?utf-8?B?SkVoRkpCaU53SW1qMncrcFA4MlV3ZldGM3dlWjU4SjZTdHkyV2VUQ1FGRHlO?=
 =?utf-8?B?UXhzbHVUQlBhbWxpeUlvQ2lQWHk3ZisvM0xQMUg0K21KT0xwZklyQ2ZoSkth?=
 =?utf-8?B?OTZ6YllrZFRJSVpCS2dNb1hNdHBFd1hTU2U0bXB4bnV5NWlZdmtnQWRERWZ2?=
 =?utf-8?B?NjJBMXdlcTk3REpueG1OODByOUtSeWhGcHlPQ1dUdDFLOWw5OHFzZlVJYlJt?=
 =?utf-8?B?d1YzbGxkeG9rdnBVbVZLQnNZeWZFUHVTbTVtREhYVnhoMVFpb3BHY1RjN01a?=
 =?utf-8?B?Yjc2bXNodTVsck81ZnJZYlFSTnR6WjcvTzRGRUJrODkxWWJ1Rjd1amV1L0pH?=
 =?utf-8?B?YnFmZHJuZld4TDh4UVNNWktBajBXWHdLQjN2QmdyOHcxVlRPU09qeU1YVXlS?=
 =?utf-8?B?eWkrYWh4V282Nzh2TzhNa3VYWi9yMmJ2QVg4UDRNMm9PWUNBbzhaQzBaS1dl?=
 =?utf-8?B?OE5EdjhJcGJ6UU4zK3NLMkNNNUFjK09nS2E5R0tMWWRxNDE3NnI1dndIdi94?=
 =?utf-8?B?MG1ZbzkzNXoyMjNnNXcrQ3E2a1NBL3Nna244NGZPRDVmZ1NBc21YZjl2VVRn?=
 =?utf-8?B?R1Z1ckVHaVBtd2svbmxENm5JNE5XVHBOeFJtYVExVC81bldEbHFFRHlGYXBG?=
 =?utf-8?B?bjR3cVU4aTRXMGp2Tkd0TU16SDljMEpCWW9WWWlSYjFlclMvOG9ZMjVZSXFv?=
 =?utf-8?B?Y2FmM2ZvOFZ4RzFDTm1rNzN3c1k0bDlKSGR5bU1LTnpFNDY2ZTFRSTZyRVRU?=
 =?utf-8?B?NDJhZEh1clorVWF1b1loNUVPRVVPZS90ZUNPeE5TZnIrL1dFUmRCSDNSSjhZ?=
 =?utf-8?B?dkJoekpWWld5cFF1M2hucTh3bW1zakpkRFFTSy9CNnhEbEFBZHdlMWxxaGJW?=
 =?utf-8?B?QW96SGxEcjZteWNrclphd0UvZGg5ZGZXVVVrS21Db0tLc3JrNnVPckhQWUxW?=
 =?utf-8?B?RHZIU0QyWTJwNm84UTY2RG9Icy9GeGVQVkl2elJpbzJDaG8vbmtaY1hpUG9m?=
 =?utf-8?B?eVhlT2xFQWFqWU1YZGFlOFAwTlFQUjNYWUN3amJyMVB5b3hLeWp1WWVPWFNI?=
 =?utf-8?B?NEdrZFd0ak5jdkZKK3VaTmxJSjhPSVkrSGFUMWJLQU9yWm51Ym1WenptWCs3?=
 =?utf-8?Q?jkQDwvJYK3S/cBYmUoI/m3IH/zblD5FTul1IsYZ5mgdmg?=
X-MS-Exchange-AntiSpam-MessageData-1: wRXLiVewScaIgQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1bfdd16-5731-4349-db5a-08df51bef1d6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:27:45.5481 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wZX6S27IZOMNDI31qSKf8ycgCYZrOxWDL/PKwQ5Nwzsy/Di1A7OlbTWx378TTzZbAYuRbyBwIUQkA97TSBSqvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB307772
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

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The driver no longer refers to the r570 bindings, but their module is
> still declared, and its generated definitions are still compiled.
>
> Delete the r570 bindings module, along with the last comment that names
> r570.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Reviewed-by: Timur Tabi <ttabi@nvidia.com>
> Reviewed-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/fsp.rs                      |    3 +-
>  drivers/gpu/nova-core/gsp/fw.rs                   |    1 -
>  drivers/gpu/nova-core/gsp/fw/r570_144.rs          |   31 -
>  drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs | 1060 ---------------=
------
>  4 files changed, 2 insertions(+), 1093 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index ea08cd58346f..5976a1730981 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -259,7 +259,8 @@ fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info:=
 &FbSizes) -> Result<u64> {
>          // As per OpenRM's `kfspPrepareBootCommands_GH100`.

Think this comment is no longer accurate.

Otherwise:

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
