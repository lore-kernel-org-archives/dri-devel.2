Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41417606A689
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PThUiye1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F31410E57A;
	Mon, 28 Dec 2026 11:30:45 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FCCA10EDE7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:30:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x0WmK/P4ElKTBRk3POuAa/ZOtEIfhEZ3QBa1E+Fw89AS13B2lQbupa+3prIhTZlMHmDcDt+ejSYwPTYU7daL5NrFL940u0e4N0evoH04u4H5Gkm3xX80Xku68BPHa3fpk3eZycWO3oYc793ud6n6VxiaiQ1TGciCQQclhLkGEY4dbT6BoG4o8FzXNE2HQofV7BIxbaXBNGOwGzZACLO8ct7JUIX94/ajbbPJm1ltuP7rHQWYYVrGFYeQT7uBP/MakW5f7udh6PKjdU8LPxsxwVQZXTHEwSP/vesoi/RhRBSGPseDldhNkC+rjSB9v0Zaik24k6lizFfsc2BNJz/0lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OS2c9lZrCyW3LOvd4hmsZiAStGLNsFoYWtj2ghlPgfM=;
 b=s+Kpw1VOLRFYo9l/UY9VJGjcj+ryLRlalmX8yzXlm0eX7jIxy2Ehp4JX9qWdzJ0xe6RbFRBIbVxOae24CFvecIxSxeDfiiDXbAzKTplUoAiEMXRcL+vioHpUYdGzXG7Oavv+Cc1IfkWr03aXGpczxaS+PDS3gh7pmyR6WclF1ywQamcCSBklUPs/Wr6zVmirpKUl2UfMgWYoLMs4sogpBc/98RweF1gVmTmu0fz8YNMGg51fSIp0HwJlBiLaj7UnCC2jpLA0ksf5P58GSCLLw8n8Q5S9hAsZ0uHu5N9E7+LKOY+Il2tzGpZjvaA0wwxhT+Jwkp979iCYdjBGnHTIww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OS2c9lZrCyW3LOvd4hmsZiAStGLNsFoYWtj2ghlPgfM=;
 b=PThUiye1rGWNhL2pR0RVP6OKZ+s4lgyEMYn6xTRMFVmDNaLqoDxP13zBb7YdQPSq0hLzb1wYED7yAOVs+V81g0aQ03+yiMLydWVoKT9QtSaZQAMGLUpFZHR/FHmA0h/pN5LE8S4bOiv6AoJSdDu5iy1FDHsOgSZGWH30Myvz2nwUQbRC606j5cBYjPxczht+aHLZ5jFiM1jgwbWK8rrJj3iKQUhQAz/FGiSzUteco+aoouP2Es7n6IVXSoBphBSIMKkhi4WOMBkbt7bULz2Lbaqb4bZCpJHd9dVowxxYd0PTptxrwdwpDjT8blEIbdVnwiaE+lfmXnkMUh+3S/c8qw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB6487.namprd12.prod.outlook.com (2603:10b6:8:c4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:30:23 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:30:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 20:30:20 +0900
Message-Id: <DNWBY52ZA5Q7.2GACMIQ60RVUU@nvidia.com>
Subject: Re: [PATCH v8 02/32] gpu: nova-core: vgpu: decouple boot state from
 the manager
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
Cc: <dakr@kernel.org>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
References: <cover.1797530386.git.alkumar@nvidia.com>
 <96a94fc7aedc35bfd097409ed5d80b49f235e2d9.1797530386.git.alkumar@nvidia.com>
In-Reply-To: <96a94fc7aedc35bfd097409ed5d80b49f235e2d9.1797530386.git.alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0280.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c9::8) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB6487:EE_
X-MS-Office365-Filtering-Correlation-Id: 02486df2-6a8e-4662-3421-08df64d5f666
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|261223233116899003|23010399003|366016|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: pYgEsjR4D/7vVsQUiAzErF9Mu7Fm/XSmnhFTOok9Akzo5D5Ya0EiNGFC9DbIsGYOiG7wH+ItiDblUXP88XzOknOvKMQ26cyuy/9kXC6AsdqqBr2BRzBy0YK8MYuNx4hfgeWenD7P0w9iO/o7dbG4/UHJs0uSJBngAzLFQ4dNW1C59m7QTulwMjmzec5YAgndf4RP7sUfDvBNeWZUrulTuIdFNTWOoH0bRGIj60H8Op4YJnJZwyl5jpGwWixlM4n3tg0AEURMrRLpEsKpjGiaJkL1587YQ/NZR6FOwTpIxrW3ZgrTPMDZqjkDg3OLPH9acYlqX+N8ehRhrCmJK58FUc2S8150LKtM7MX/KxQmV6eZ6rp1dZwaM0inbQ1GvIGA1Elu7MDvUHBGNtqHMiswgs+VmG8kU428wskR2C9avEE2iSrgAAuD8kQqqL5kxrbMSPgal2CNMPaksXuys1JLi2qmoxVS4LL+5gH4h7XbdJivpbMDNA6X7XWKqxyO81ON0T1lav176/4rC0V9h31/sep9Fto4hoQG7D3A+uYpvz+Fvvp3NQgW6vXSMkAedRP3G48Jss0zPF6eFrEhEYNakBl+UsUvdcAL1nssFpqxdsjwqtuCvPDcNs6P6i5tJCKRag43sQNHisKXBSuGaO2Sxq0O+2ksjDcDc+R5WYE1uCg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkNHUXIxc0NFcmpnaG9xeGRJMW9abjk3eHYwR0I2YkYreDlQNUJpY1RHVFg3?=
 =?utf-8?B?NUsyRGkrMUQ2WFlQcFIzUGNzQ25uZEFNMmtYOENBeGJOTVBqbGRSN2NtLzRU?=
 =?utf-8?B?NUJRT1Nab1dGZW01cUF1dTlYQUVoWXpEMkgxMW03Q3BwRU40Ny9LQmtLQUVV?=
 =?utf-8?B?ek9oTlN3VU9LVUIwZUNyM2g5clAxUXhXTDhqUEU0UTB4SnBQVi84YzNHb1Zq?=
 =?utf-8?B?K2VEeXFMRHVPVW9iQWc3L0xYN0JsUTk5V0ZENlpLSTBoY3FiZXN3NlZiWngr?=
 =?utf-8?B?ZnZWaUN3cSswWXB4cTEyaWV5NzNOZisxVDJTL3dXWk9sSU1CTDFCVGZvc2VU?=
 =?utf-8?B?TitNL21jbjdySXRDbk1HelpOWjYyL2poMmpzb0lmKzNxYTV4Ty9BRE1mWkNh?=
 =?utf-8?B?VG9HbTFTVGkwR0RlQ2ZOQlVUMS9QbkZ2cUkvamNCM29TVDdMcisxa3NUN1h0?=
 =?utf-8?B?dTZ3TzFJS2dzamVWQVRveGVRb2ZDNXdlMnE5clJSRVBhdHpOUFZmcWs4RnpC?=
 =?utf-8?B?elhvdEpuaEh6eC84OXZXUGRNdktOUHk3c2s4NGFjeldhL3k0RENvdXJnMFly?=
 =?utf-8?B?RkxmVmU3NHd5RnNEb1gyQnh3Y3lHRm9oZDFJakpNeC9UY3ZnbU4xUldIYWk0?=
 =?utf-8?B?eWJNSlRlWXZuUFovbWMzYTNudnlBYjNROVRBWjZ6WWR6TWN2RU53cUtxM2Ex?=
 =?utf-8?B?VE9nWFJkYmpZajZuUmNkVE9XU0xvWnFaV1JINHB0cWhXU3p4WTJHT0lRRjlr?=
 =?utf-8?B?MktvSnMrMENaVGxSZzdadkFRbnRsL1YvRklteG4zU1pVb0lKd3JQMWY1U0N5?=
 =?utf-8?B?cDVOZ2drNUVJUWxSaFZCcmg1WXBOVXI1Y1VzSnZEazROLzBCZ29nYzEzdUl5?=
 =?utf-8?B?M25TRUt2T251ZzRLNWh6ME9icUpmN3BtN3lTOXpJcHZHSmdnTi9udDlIL1Ez?=
 =?utf-8?B?Ni93MzNNM0tjVjlFdzYzR0I5UEQwWGY5OGdxdm5CZUJQSFprWkQ2NFYvNzds?=
 =?utf-8?B?STZrcTd5a0FXVWNRSGk3ZTZwQ05pMGlpdUpZM0F1RlJyc2cwaU82L1QycHhW?=
 =?utf-8?B?SHlzc09aK1Qxd2pZYVVpNUs4dm9xa2RzMWdvaFA3ZXJmSTY5SUJad2NMTkNq?=
 =?utf-8?B?ZW1XK2ZERW81c00rVVBEYWhMQUw2eDlZQ0VlNlVBVVpqbGtFRGFjYUlsRGhG?=
 =?utf-8?B?UWZGY3ZCMlhxTzFReDZKVElYUXRjZiszM2NHcTJrckIyUTBBMWlERG5MSlJn?=
 =?utf-8?B?a3ltcjdTeFpWMHg2eHlvYVgwSnhJOXlFWHh6U2pLSzdMUVRTSmJyL25ucGRK?=
 =?utf-8?B?WmhMTGs1K2NNSy9kdHZGSWw1c3daQW8zQ2JjSTg4YnJKcjJBcXJ3VjVsdjVQ?=
 =?utf-8?B?OG1vbkkxM2JQQVl6NFJXK1l4QVI4bTZ2S2JpOEkzbkRxV1ZTcmNiQ3c5Sm40?=
 =?utf-8?B?M1dGNW9USVQ1SThrSHByVHZ0Y3FtL1lCdTI0b3M3TGdsV09uMllGU1NBa3NC?=
 =?utf-8?B?TTdkazFBY1UzMDNJdURqQS8wMW9VRDRrVjVITjBXU3hqelAwSDdRd0l5ZjU0?=
 =?utf-8?B?QWwxWUN6U2NpMldQS3RNU2U1dTdmM2xJOHJNc2p1cDh5R2cyM1ZvNVJTOVVR?=
 =?utf-8?B?ajNMRTQ1bGdhaWg2Qi9PeGFySGpST1JZMFNTcVVTRno5Vkw3NUV6ZFVEbW9V?=
 =?utf-8?B?RkhXZzV4ZmJFTWtsTlQ0TlpmNGh4OS9SNVNtWmZvaDExTitpQjNsdUkxMEdk?=
 =?utf-8?B?TWk5MkdrN2VkUUFqS0hsNmx1RE8rSnp5TW12UnhOSUpSRkpSOEVRek5OeU1j?=
 =?utf-8?B?QmZaUnVkV3RpQjYzRmJWdGpabHVQU003VFJnTERNWVdrenNaTy8yM3Noakh5?=
 =?utf-8?B?Uk1nK1luZ1R5b1RRSU5ieDlKSkJjYzdHQUgwWktBZHMvcm1LZ1RDTllrZ2hE?=
 =?utf-8?B?cE8weGlzNUs2ZEREaWJLRjNpWUQ1cVpQUDN0QmxFWFZ5eTFuVTk2dGdyQzJx?=
 =?utf-8?B?blFoUnl3NXFxaGhhOTBacDhyaVcvVHVSV29tVUxsc1RVakFLcWhENzdjRzdp?=
 =?utf-8?B?MmpZYkZwRCs5L1hTbWFyOUJqYU5JSkdlU1NubGEvbEptUFFKVjV4RVJmNFB5?=
 =?utf-8?B?TUw1MGZLU3FJMFNyb3hMRXpZelFUWlNzR3N3U0JlbithMmtTaFNXeTVQWlV6?=
 =?utf-8?B?Tmo2M1B1VzhIcHVIclFPaDNjNGRGek4zcC9VQ3JrZ1JzYUZGdCtnelhvcThL?=
 =?utf-8?B?eklncTFxZE9VRlFQR3V3eUNZN240RlpmTk9zamxlMk8rMkI0eEJUemxsbEpW?=
 =?utf-8?B?WVV1TmNqYjFZcHFNNHEyTTBoVFRYV01SYTVnZkxQbE4wdFl4RkYwN04yYnJO?=
 =?utf-8?Q?SPaa2NItL2SpaahEVMis0AMefuG6Y1SIE5U9kJH+CIIrP?=
X-MS-Exchange-AntiSpam-MessageData-1: QwVvqG6l94XBKQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02486df2-6a8e-4662-3421-08df64d5f666
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:30:23.6674 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Scn5mW7Ohs7Tl2q6FjA3iHznblHD6ueATniIT6t1kPyJuN4iBDN6ielS7VWzSsWCUZ++9/wmq+juj9WwyDFPqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6487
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 18, 2026 at 3:44 AM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> GSP boot uses the detected vGPU mode to size firmware resources and
> populate GSP_INIT. The mode must be available before resource allocation,
> even when vGPU is disabled, but neither boot nor unload needs the runtime
> manager.
>
> Move state detection into VgpuState and store the result in GspResources.
> Copy the state into GspBootContext, removing its dependency on VgpuManage=
r
> and keeping the state available throughout the firmware lifecycle.
>
> No functional change is intended.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

Pushed into drm-rust-next, thanks!
