Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDABA606A33C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Yive6x01
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52FF810E358;
	Fri,  4 Dec 2026 04:38:59 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C257510E358;
 Fri,  4 Dec 2026 04:38:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FM7skWkn1aQEvMcnAdZhGsMEneDIQCVqAeVmQcojP5PVuRHBmCeh7xm48SwL+e12tgNTPFV4xCxCsm/XtJlw9VjuzP3HJNb0Nj4rRvP8JsY1P444Ha0vD2ynCn7tpByDxIaoUC1i+gLoUWUQLz6o4VYR+wZTai49s46HY484qFH6QoqAOh8CEKgAW9Edo7cZvr5G2WCJlgJclSzbljFNX69+Hhq6uxsa1SFlAzTJ5sd/VItDiLum/z6ueu+UVWrZy2ux31JmI5kl5iHCi+VIZGMaL/5ZbLtEir7jmq0mDFF/fBLBHpluq95AYBLh8abwR048UpomvCNXEmKXPZz1Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BhYjBZj+JD3WYgVcFDSlrPDHwdzbZ6QKeQtUmXljKDA=;
 b=OMv9GshAunArX6nwxEmhdu329gTf0EBwx64GJatwQNnM0iDHvrr59rLVUJI6Etm03aKaPHR3hIV+VwzF+2XLzgoeRFPh4FHbydiuVv3ATpn2oZVQrN8tnGr+VCJDjC7zKWPZGkBpbIUb0OFRqxJmJJdI16yzwFYkdX12wKEw/xdtyJoXOf9bq4s2MJ2xSzrWFRd++NSZ8aKHmi5qmEenHjU52n+vYDWIkwVazbx3dX1TnfPwQfilPqUZZMM3f/7FPeIKcwKTOu09OV+hGBukz03iLN4ZRvMAqWNf0hG5lJOj7PvoSbjgsskzagH2aRqpQaqyhObGRkn+cc/re3nTuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BhYjBZj+JD3WYgVcFDSlrPDHwdzbZ6QKeQtUmXljKDA=;
 b=Yive6x01KjE3tt0je2Aspo37j4LkXgfK2lTHjcxI0t+Q2e9TUpnkAXLAMsqrD1rqEsiejaVtnNKIuIONfJPp2g7RNidRLBOkJ63bljRsw6HF1zPKS107cA8eMtrh+0hgPC9Jw5Wa8/98HfoTHlkZhqVOQIGwXXUmBq8twUm+mkbTGgpOlb3oXVpiHn2dAEiTQMQ+u/WWVV/57Z50y/EVIwEh5AftvC3ALmLxK5fC2iP5Nr1KnRho3iGfk98W85K4U28TOcLT3bGklwF6XOgoMq/dYl9m2mc+HjNcgHS8wTvvl7MyVSERsNdTN0vveAAHBUE0y/jiqPJ7YwoGuvxNhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:38:46 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:38:46 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:38:43 +0900
Message-Id: <DNBO5WOC76EI.2M9CGKZMUA7V0@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 06/15] gpu: nova-core: firmware: add the ucodes firmware
 loader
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
 <20261203-b4-r000-switch-v1-6-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-6-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYZPR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::21) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: bfc7b3cf-1a57-4057-2c56-08df51c07be4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022115727099003|261022075727099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 28FAkMWRcsPhFb/vz7xzFAGVK7OvCT5OpcNfxqkXpbx+csWwkAY7QlWLBdRrEl9GMVZTxP3TTwgamRGnL/KTPRJ3yt+UlTip9qefFP+isp/stbShVReW/1B7kMZGQ1CB5VmOhse8svacVTDaSpZyin+LshJhaB0Hm2E7fS2StDD2Ns2CjK/tDmXhvIulQn+ZdsNtN/DV1vVbjt2WlZKW8xEO2UEuS/dtm4SFAfx+SYZYUEdrjHyeBwMsh/AbPARv0KtpvZzttNvLgtw/eh3/hWP1U/WNV3UeIWmBcjd80OByU4cQyHiiCHTnKH8IuT/GreXyOchI205JjBR8w6JO/dV/26ro3YeedrnGip5vBeZsFonnoqSg84637QbpEe2MKbyuEwuN9FH2xSMfO34t8qZ2tPf2EvzANjttDZDz0SNG1TsrRpFu7MLqLU2kkq4FVAicrAs2OUhTniBFvXCPd5FqKifj+5b/XlYg6PoTsWq9QxvlkMl/0pdhIvOlFLWAOcMBaDNeRLHSdfcp+sDQ4Cm6XPKJcJgiSZj5DUkUfnOWPZe1I7mZo2kZ8qELh/iDAyWUECLBIm4iLtUVte/TSSU2gI3JJYnFC5duV7X40o+x57ZNb4M6x/BCP7szEKPAoJucQBOB2XmKV716NXFW1KxLVcuH2kvw5wsDHh2dOq4PBraKst8kz1IXX+u6bgMRU3c+c90PtkgAEhVunspBSg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261022075727099003)(261021121427099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RlQxbVFkVW5nU3JGN0ljcG5IMjdyMmkyR25sUS90dklwUWxwck5zT3BrMWh3?=
 =?utf-8?B?MHR6T2ZUaXZHcFVNbFBnd0g4OG1lemJwdlJTS2MwOUxrNFA4TThwa0NUcUNJ?=
 =?utf-8?B?b09aTzRCalhQZUFZcGpDNEQrWEx1VWlXZktrT2F0akxkaTJzZll6bW9XR29L?=
 =?utf-8?B?d3JyRllwL0RMTG5KaC9hUjhNcTBMVVdFZ1FDR1phV0tvWXJyR29wUVJ0QTZH?=
 =?utf-8?B?c29vRnlKZ3BvdlNXUE96amJhMTB4bDlmOHh2dzFhWGNHeWNsTWxVRFdJSWhs?=
 =?utf-8?B?Nlh1QTAwVWw5dUo5R2lIOGw3OHNWeDFXZncwd215WkJvMlRBYUpvVlpDcmow?=
 =?utf-8?B?enZGd0gvY2pZWjZRTCtkNFByTFRMbWRmZS8wT3cra1k0NE92MTBySVhSMUM5?=
 =?utf-8?B?WW1oaGpubFNsaW9Nb1VpWEZFU1QzR3ZhWW5aK2NENjlJWFB6cTJZLzJuUnpN?=
 =?utf-8?B?THEwSkRvRjNvcUljSERMRkUzUlYvaVJHc2E4cUdwOFdsRzRqT1M2aEt3Z0dY?=
 =?utf-8?B?RElQeXY5WnJZRVN0czVGRGR1NjZSc1NjWXdnRkdjbVJQQ3BNSHFGcTBOdXdF?=
 =?utf-8?B?M2Y1RjNnSFVaOTJHTFFRV0E5U2l6UGlrSFYyeTduM1VTUFhJU0Z6Z0FIMGwy?=
 =?utf-8?B?cWpsb0JEbVdGTnNBSCtJS294VlZScnF2WXROQ2Y2R0lSckZnb0pGclgzeXlS?=
 =?utf-8?B?UnRWdEsvbjhERDBQWXlhaW9LdUduVEMwRzUxSG1iS3JkSDgyZWNIT2o5Zjds?=
 =?utf-8?B?VnBqRFQ2YjA5VVZ5SC90RVV2dkJQTlhJSW1nWjh2bm5mRHhHa0IycTFRNGc4?=
 =?utf-8?B?dnR6c0ZsTGlCNjVCUmZ6V2svOUdqSUo2b1paN3dFKytrUWpNTE1pb2hkQXI4?=
 =?utf-8?B?VkorZGIvVWxEb0tSa2dWOExPcDRlbi9Fb1hsVEJ0UkJ2ZExqa3p2VFJXWUdC?=
 =?utf-8?B?cXYya25CeUsyUUlYZG11N3kvSUUvVytSQUZQMyswa1dPMy93c1pObXVFUnJj?=
 =?utf-8?B?UXA4RjlUbkVCOTVsVnNrdDZ2UWNucDVnK3F5d0IyWEZIS2VmVmR1MEt3KzhD?=
 =?utf-8?B?a3BDTWIyUWZNb3BHTWY2QWdXRkZDUVlHWkNmblg3MmdMWko1SXVzcTZ6THdv?=
 =?utf-8?B?ZXdVQ25OMjhCZTZmSGwzTzNtMjJrV3lRU0ppalBiUmF6MGxGdGJMMk8vNUhj?=
 =?utf-8?B?ZUVDY3d3dFg3M0JudThOSzhZR3NORXltZk8wWE1XaWM4aEY4b2xzM3VUS3pv?=
 =?utf-8?B?c085aWhHbjJMQXNlc2NPVnlEUEhRcWFCV3BSRkszeFBWdGFRdkJPbXhjRUJN?=
 =?utf-8?B?TDlFVmFCTDE4dlQxSlM0Y0pjQUhXY0c2cno2UEV0R3ZMUUVDdUtyT290NXpv?=
 =?utf-8?B?R2FYY1JOaGdhaUh6d1dNQlBQNzQ5TjJpRzloUGlrS2tyVUlwY245Q3RUNm1M?=
 =?utf-8?B?bmNkem5rRStJTEo2aHFzM25FY3dXdUQzcmdhZW1EN2Z3Um42RTFCbDVyK044?=
 =?utf-8?B?VTBhUEMvR0RXNkVER2MrZGl1N3BZbTVQOHN5bGZpMng3Y2ZCZDN0UkZDMW1p?=
 =?utf-8?B?WFl5Z3p2TzJhR3VuaWoyelc2ZjZsVklIM2dFUUlmZFg1QUd2NDBLbGloWUU1?=
 =?utf-8?B?azl1ZWJlQzc3Yk9HUmpHTkhqTG85YmtaSkZmc0VVQ0hpRnhUTUdMdG5KNndX?=
 =?utf-8?B?OEtzNldzWWU5QmUwRXpLc0pQODNzbDkvL3NuMTJWb0pmamtGbGxmY0tiQ25m?=
 =?utf-8?B?R1JzMEwwU3BRUkZ4cGJOT1QyMUpnYWJiNkQ5ZWh4RDl2b3ZIR3diQlFpVzY5?=
 =?utf-8?B?MDBxY2JReHdQNDc5SXNFdEltYjRlL3B4cVc5OGRoQitkSkxzMTdXUzBHUEUy?=
 =?utf-8?B?em1McFNTUjVYTGRQMDNmdll5VC9tQjRJa3NOSlFFa1hBaTBUdU54ZW01MWtK?=
 =?utf-8?B?WVk0R2U3QmJSRXNmbUx2S1dOWkxhSmdLZGFKS0ZmSjJVaWQxZlJIOE5hS01z?=
 =?utf-8?B?T0Q4MmNiUFVPRVpRbHBRbmdUM2F5SHk5bGFXZDhkVDk1Z25iZHJZcEEvNnJ4?=
 =?utf-8?B?S292S3ZRSjlDYTJkNmVLcmdDUjVMUlJPZjVLMEZPOUNUUWYrRG5JQ25NZzM4?=
 =?utf-8?B?Skp5Y0N6YjVMUjFLQ3djSS9NNyt4WXRwaGlsRFBPVkJXczdKNFFwbGhMRWgy?=
 =?utf-8?B?VDVtR0RVVG9ZY1QvSDVaTXlvdHlxRkNtWk50ejQ2WTVTS2l0VG5FOGs4dTRk?=
 =?utf-8?B?VVZnNm1nMnZqejZDWUdkUzhvNGYzZGw2eWhLQ3RRcVN1bXhBWE5GYWo2RE9V?=
 =?utf-8?B?RklQM3hyWEttRjlqbzMrUjdNWXBKWktyMXhKUnk4Mk52UjgzUG9BSVJsUkNX?=
 =?utf-8?Q?CiOUUNlAAB5ysU4b7aTGiq+vEA0gmRb5bvZiiBovYi476?=
X-MS-Exchange-AntiSpam-MessageData-1: h8ofw31xuXs2TQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfc7b3cf-1a57-4057-2c56-08df51c07be4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:38:46.6391 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UeegXBFI2ArGaVdQmLI4MWe+PjrexW2npK7h2zrpNEmjfXTuUBrQKjx/MlW45dOH+GJzLaEYIqZoeFyk2NjyTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 GSP firmware includes a ucodes image, microcode that GSP-RM
> loads at init time from a buffer that the driver maps for it. The image
> is described by a TLV whose FILE tag names a separate file and whose
> SIZE tag gives that file's length, which is the convention that the GSP
> firmware image already uses.
>
> Add the ucodes loader on top of the TLV parser. The loader maps the
> image through a radix3 page table, as the GSP firmware image is mapped,
> and the image is required on every chipset that nova-core supports.
>
> This is part of the r000 support, and dead code until the switch.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Reviewed-by: Timur Tabi <ttabi@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
