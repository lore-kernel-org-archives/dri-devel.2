Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CEA606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SaJ+R1rW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F0C6112E76;
	Fri,  4 Dec 2026 09:54:55 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013041.outbound.protection.outlook.com
 [40.107.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 697D3112E34
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:54:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s+vvLLFdE9773zwsYVUKJKFmreyEKKOd/2rCcWmKgBcNJE2pwx0OWCdB6FZ4n/XhUCVrvGRUCMF29jObEesXjycuNK1OM9IpvG2PTNjC8GNxOfNcFuCUS2EAJbw8RrkhGvsX5Xhfkru78wh+/KcbSyHc6bQ7RZnHnWF7ZGvvL/Ve1Toi87p3BlUwBC2AqUCwBHOBzwc3rNcfEddh29S6iJbsPC8mpynLJ6OevWjTSj3mzAP+ZdI5spx3w3gHtZpuegvdgfi/qjADpVWYEPHkPeWxC8KF8N/YfFck2UMR/COK4XjUpsPls7igfX5dHyKcEoaD73YtpeS4YLOqnXGu7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rIxg65ThhaRLuEofbe/cY6+2ZwVq8TSluNw2Igt6z8Y=;
 b=BfkwBwstQKGXAxyMJW0AEJcwzmxmDBklH16otVrKmmlqhZl0RX12PuVrykEI8cdVCeUbihpXtaIgLACXR2FYbv2bYikmdMgbz/3zrWNeoBamFtx+AEdFmrU0gHoF3s55Jg3mMAS1+Vboa2q7Eyg2qpEyZLr5dnkuup1LkRo8FETlm/L+a5/6z4GoVM5eFexH/iiH1z0WBywuS3zhG0BZIl3EZ8nB2JLwOyrM/pRpe0WCKlZt/s8FBgGbT2YjQrka8yWS8cprIIrOogQb+h31MWG3An4XclLLiRdc36flV2H34PdZpM/NvIHcssNuydzwRFRkfm6Z/gl8aPX6ofVWlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rIxg65ThhaRLuEofbe/cY6+2ZwVq8TSluNw2Igt6z8Y=;
 b=SaJ+R1rWJ6wY201CR2A3uisCMVBle1MZoAGbAZJNVvh+bvUvyD2vtHGl/n86Q/2O+9erPzUoRt1F1bWOyngrqNQzBDdLCC67aEOOx9EJDbgJ0EAhrFQsT4V7VdW0PW8BFieoWbTyxBnuq3U5+tH0R+1Y72S/l4h/IzARpd1/ZuGP+1xA92bQFLFIuV8d5e2D5ZLgF6PeDN6xMPfTMaXAIrAQv3i2aHHtFQovrONRgqp6Z8Y64nEeInq4jwU/mM2BJ/s5BTy/98GcPAjUu/g1qlwMUQJ11d5ZtnevoUX5E5vbV3p3FlA8W8Cyt4icSBRmHiaR9c8rm3J98NB7NYhvhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4SPRMB0040.namprd12.prod.outlook.com (2603:10b6:303:186::22)
 by SAVPR12MB999169.namprd12.prod.outlook.com (2603:10b6:806:4e5::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 09:54:45 +0000
Received: from MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac]) by MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 09:54:45 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:54:43 +0900
Message-Id: <DNBUVUR4TW0W.3MBJYVNWC13MA@nvidia.com>
Cc: <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, "Danilo Krummrich" <dakr@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Subject: Re: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Ivan Tverdokhleb" <mbkchelofficialdev@gmail.com>
References: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
In-Reply-To: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
X-ClientProxiedBy: TYCP286CA0129.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::17) To MW4SPRMB0040.namprd12.prod.outlook.com
 (2603:10b6:303:186::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4SPRMB0040:EE_|SAVPR12MB999169:EE_
X-MS-Office365-Filtering-Correlation-Id: 2578ef4b-97c6-487d-4e9f-08df51eca03b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|7416014|1800799024|23010399003|10070799003|10067099003|261028144727099003|261026121527099003|56012099006|261022105027099003|261026140227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: YYKwshtMNZYj7CzzAl6wajWBsIszwAW590SwO52NqkqP3aSORLML3egQFHUoPmIac/LiSFJNtr/5uvsVWMH5P3S+tV3FT+gTF75tlSdNawpNM8vMAaIVRNMqTDKJqov6KemofcAX1sqvy9UXsUd1JGNZgus0sazWN5HgYiTXURlE+zOc7X9jkKyzXukKXx4k+OdU12woZOIjy0Qaw8/4Ul4WGwecn/p9QzFhT1n6hvd86dAP2laZiKInyKsua55BwrCHwUzblG1IbCLhzheDj9/tEf42SAR1mOaj2vYyl/cyZyIT//rbl3wr7x4X6akXxko0kuQtPTDWLTbsQCxwV4td4mzg4QYTmdxC1pzkThlDSMf9fwVyJMGGJ1fXwC5Vy4OkwT1dxlGCzPUk/xFeKdQBPXgnbmMXC0qFakSDzZXdgJWd3npeU9LiIe99GAGpvzUaCbeqtbeLSuTcZWIzWUlDy9CC6CAeVozfVMy+s/D3ACBVkhAlZpLktvhU8OyEQtVTD4olKBvbvjI+xmxfYVogM/YScZby8kCumCbwTqvnWpCwogz7+y2IvuJaxX2/Q2A4SRyOo+e7xDc5J6hrTZvfu0sQlHJsfl/LX+dHuc6ABMppWy/5SjAE3a4DF6+pf3xlz41PshKysWJWcnwAYxuK6uRMQrnj59cVRPl+3rk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0040.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(7416014)(1800799024)(23010399003)(10070799003)(10067099003)(261028144727099003)(261026121527099003)(56012099006)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2xwcVpsV29QZjdnUEJlRk9YeVNpcGVBRlhkWSthd3JmVnpBUG1xN3JJc3B0?=
 =?utf-8?B?a3paRk9zV3d4SGtDUmdGU2t0V2dyL05jODFCdExzOWwxd2NkU29lYTNKYjNw?=
 =?utf-8?B?WlZYZ1p1MzQ3bnN2SVdlcHorZ29kazkyTGFOZGpqMVFMVjdtOEdxL0FwaGNX?=
 =?utf-8?B?UlZvQ2lkNUhZT2YvUmJ2dzZXbjhCMk0zMUVKZ3B4dmQwTVhFOHVvMU1WVTVX?=
 =?utf-8?B?K0RybGZkd1VQWFNsWjJMZFVZNmRWZm9OM1loajlBR29UMlBWQSsvMGMzbkFY?=
 =?utf-8?B?TGp6dzYyZFlJZW1LRlloSWo1WW12R3lzbkg1VThaQ1BNNU9hTDZselpXT2cy?=
 =?utf-8?B?UUh1dDJ2YmN0aXFTd3VFOWNmMzNNUGFkVUx4OUpkTFdQVHFmYXFHSE9JOVJS?=
 =?utf-8?B?Um1RSnVIVlFEZ05wb3BiK1hnd3pzUkU0S0ZiZWhGaWdMYzRxVHd0UDAvOWxl?=
 =?utf-8?B?aUJPTVh4djl0WGFpK1pYUEhoRnhWb3U5VTk1U2hxWFRqaE1tVU90Y1ZpcWV2?=
 =?utf-8?B?VzNvNW9qMW1JaFc4QXhxVzk4MkJiWGsxRTNSN2VhN0NNZk54KzJJRGFGQ0Zm?=
 =?utf-8?B?VmhxSnYyVVZCMkRNb0pXM2doWFl0d3RmNHovMGtTYy9TcEdmODI0bXpJbHNF?=
 =?utf-8?B?ZmRWajFBQkJxNU82RTBIY3QzeTJ0dzlNcFR0RkpxMnpCbVFyaUV0dkpHUmNp?=
 =?utf-8?B?QkMrZ0hxUGRzSnZnbm1oYWZ0ZkxnSGM4VEtWaTc5RzgyMUZoeEZrZm56MG9T?=
 =?utf-8?B?SitUUW0xckh4dCtEY1VDNDRpcmRIUjhhZmUxSkdXNlA1NjY2blFSQUs4NGMr?=
 =?utf-8?B?dyt4eDlpSGUzVThkWFo5TlRoYVAvekUzcjhENHpCaWJqaDNMK0NvbmNtaVBi?=
 =?utf-8?B?R0MyaVVMOVdGN0NLLzF1cUJMRkdub0QweVBjeUpqOUF2TWRaaHVQQXRndEkw?=
 =?utf-8?B?dGtBWFB6U3VKTHVjODh3WFNycFBodEpQQ2xRRG9ISldLQk9yQlZBd2tsdVpq?=
 =?utf-8?B?dWMrU3Voa2lwQ1F2RHA0NzJHdDRnbEhNYVJsaVc5ZWttUS82cnJlZUlNdGdn?=
 =?utf-8?B?MjZrRWx3cC9RVFlRd2tScWlmRklzNk02NVlkRWtEVklCcStKUjU1ME9nemlp?=
 =?utf-8?B?eDdQdjhjTXExL1VlWWg4U3YrVXA3QlV3VGFEOHBnTlM0a1J6TWRpZ09XRDJ2?=
 =?utf-8?B?UFFsa0xqQ0ZLRXZ5MHF2bFU4VlNaWGdyYnIwOVRsTkUwWkp0emJORkxlMnJX?=
 =?utf-8?B?TW0zQ3FiOXRla1FXcW5VMFBoZlNnajVrTFYyUXozZ3VZVmxWT1pqdGVGTkJD?=
 =?utf-8?B?cHpBWjRGd1pyRFppcHZnK1NyZ0htb0ZzWng1NGVVUHU1cnNLRnBYOVhiR0xm?=
 =?utf-8?B?NWFqZXpVa0dYYnZhZ1BaaWRUZ0JtUmdVMi9iM1QveGhQd0xXYVdVaE0rcUVt?=
 =?utf-8?B?ZDRoSjFVSjYwYWhvWnF3SzhQc0R2RzVxS0t6Q2FUNjcwZFFzWGovMm9VdG9O?=
 =?utf-8?B?ejQ4RmJ4OTd4cDM2bWh5eUlnZnZQOGVrZ2ZHeHFRdHgrSGE0SEdRVndYdTRB?=
 =?utf-8?B?K3JFMnZobnF4Qjh0SzFRaktrZkRIaTFScy8xSUdJZE9DeWo3OU9seXVmRXZB?=
 =?utf-8?B?cE5KYkZpM2pja3VnWkFlSUJ5R0xIalE2a1NuRUJ4ZzJoc2E3amhicjE1UFFk?=
 =?utf-8?B?R2g1MWZZc1F6Rlg0cUZFMEJ5bmg1eW1tVDkvTjVUV2tnS2xxbTFFRS9TRWdw?=
 =?utf-8?B?MTNtUm9jMWhEVnFjeFpvbks5Sjk0Uy9mMDlITHI3S3BmZk1XdHNtd0prL1VM?=
 =?utf-8?B?YzhydEtHaU80ZzVKSGtxN0VZeFZNaElveXJCTWlVK084NHdnZzBTODNEVDht?=
 =?utf-8?B?K05PY3BESDlPM0FkZDFYQkpJOTh3Y21lYjg1NEZ0SG4rcFB4K0lMWGF3bmZW?=
 =?utf-8?B?d2p4eVpYM2VQT1NIbDFQaHdwTUE4Z3p4RXZoUFdpV2FVNjBrQmdqRUNZTGJk?=
 =?utf-8?B?THZ4NFVNQ24xa2dWalErR2F0V1lhNkhhem5iZkRMV0ZlRG8rRlcrYjZYYkZz?=
 =?utf-8?B?aGFEVXFacmcvYjNXUWVRY2g1TkkrdWFjMnFzYUh4dG15OXBqcFlwOWRnOUNm?=
 =?utf-8?B?TmVKaWZpMVVwUzlUOWR2dWZZQitFVXFmQnpXbVMrNUcwaDJyMXQvc1pmOExV?=
 =?utf-8?B?STNRTnk2ZzlWUmt3bFUvVGZjaHdJOHZSYWtKMEdKOXRwdEVwL1pOMmx1ZCsz?=
 =?utf-8?B?OWV0bUdTWWViNWNzUlZsQ2FiRVhxdzVnMVlISkcrSkd5eStFUGlvUW4ybmFk?=
 =?utf-8?B?SU5yRTAzcTJ1R2wvNDFPTGhjSWdVdVZtSHpNclJTOGxKVDI0N2gvZjVwSmtk?=
 =?utf-8?Q?A0DXx3rEsNu+2q1Igsi8NBNZZbosCTC36szPVj7FjN32W?=
X-MS-Exchange-AntiSpam-MessageData-1: xrtVWb/aGzcELQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2578ef4b-97c6-487d-4e9f-08df51eca03b
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0040.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:54:45.3812 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O8CqJiR8Zkiq3+N3IikSTtM151ZGQMUg9UaKa7p3Lvkb6tD7oZhdsuMfnxV4KIe6HF+XGdhJqZFfDHsJYgGT6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999169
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 5:53 PM JST, Ivan Tverdokhleb wrote:
> Tlv::get_bytes() returns EINVAL when a tag is present but its
> value is empty, with a TODO to use ENODATA once available.
>
> ENODATA is now defined in rust/kernel/error.rs, so return it instead
> and update the doc comment accordingly.
>
> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

Thanks, I'll push this soon unless someone screams.
