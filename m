Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D006C606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FUDhZaf7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C84710E1C0;
	Thu,  3 Dec 2026 03:43:02 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012004.outbound.protection.outlook.com
 [40.93.195.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 723A710E083;
 Thu,  3 Dec 2026 03:42:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bkys6yLT7b1SyvEdr0Qz2VwOdjoTAyPXWZULOtNCQaJOrvx/CW7kyCAXHue56aqdOMLGdP4+hVWuYf+E1ZWlU0BNFus75AMytFwk6NztQS+Do3ANB/6bJiLHZ4VBPNCBoti7aBZdRTZ1wKjKO4ohL7jkYTm2bpi68pzhFrAGZvnZ3D1JHz84EAX8sFOPVP3weReAg429o6VdQ1QSimuLFrtIIFkUM7lb1B/kczeLk/3aC0emEdSlstobQWBnCZkARoOqnEYfX03eSKtdL3Hw7IS1VuhNR9sKpHb5WdxqJrLXV9HBo0usY0v08nVWN8MOU7u8hmnLPFSAAQKv3qSS+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iZTi/MnqNR9jkaNc6N0JVel7co4Gd4jxaEmmM+eX0a0=;
 b=wISLpPsqC/+Ih8aTp5fpM0KLn4mJZ2x1cqgxX70Qi22jexODJ2dMwCUAesd78PVogMeUYjeZ7fcg2IYb2iot38QDfd76Jywp3A3u2WlCXvunWLw9ktf92H1QdRD9h8uoGKH2oXAo4izwBWpcZNIrL/Jqoh1tB9YjJuPdAUh7cxhMYUjV3QC2cFRvtbPuLh7yNghitNsAMBV7h+pKWeFV+t180caI02emVGm/seIHNhgnKM/UTOVKsj5ooA05Y4vQk4ZTKeZ9IGNXbM8Bos4zva8w6nUspucI0Sxkn5WzNlCgmhz9spAfoyU8RipHxQEWLjybVu6jVq4KR93xBU2ZiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iZTi/MnqNR9jkaNc6N0JVel7co4Gd4jxaEmmM+eX0a0=;
 b=FUDhZaf7duLNB/zGkCbasarlusoRAu98+xt76eRCSf7hgxDe8mr/8ht0WdbEgUXaqhjYfJ3ALDOe01R1fHC4OFM+H+s1eoRqk5dJ1K4vFAYhYa59xJFScktWEOMGadM2AJIdxuvbUXXau2fpB1OkofkDZnT5rgb3qG7OMRZ8hAFnmrbELgKV+v4tpkvX0Pz4tQkuUer99TClcowACsRLsjDKqHHE4x5qSTu6m+mT/s/+rGf02negVXMjbRErM0IQzbZPI2aFruvBnzAqQ8YnbBfZcbOYoK9HgydU8aPdPjM22/B5uZrUmc6Z/lnQxlI8i29dpJtkCHl1gH0yGadS7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 IA1PR12MB6353.namprd12.prod.outlook.com (2603:10b6:208:3e3::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:42:50 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:42:49 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:42:45 +0900
Message-Id: <DNASCIM44BWP.2WJZ7U272KX2A@nvidia.com>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v6 03/34] gpu: nova-core: vgpu: decouple boot state from
 the manager
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <cover.1796191007.git.alkumar@nvidia.com>
 <e9a0dc259b6b9efdc6753713afe9772550bf4d19.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <e9a0dc259b6b9efdc6753713afe9772550bf4d19.1796191007.git.alkumar@nvidia.com>
X-ClientProxiedBy: TYZPR06CA0059.apcprd06.prod.outlook.com
 (2603:1096:405:1a5::38) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|IA1PR12MB6353:EE_
X-MS-Office365-Filtering-Correlation-Id: 846fd3bf-0a29-4496-00a1-08df50ef8071
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|10070799003|366016|23010399003|4143699003|18002099003|22082099003|3023799007|261022105027099003|11063799006|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8Yil6iVhAbnFHrcYXjY0L/hlV5otorRW+o6QSqQ75hwtwojdyxQtpNIYaljJcWgz6Hkj1XXEZMqCjGX8F7gcr2cnJsVM/UAUwKMhiaI3ROjIWsFA9zW53KIOCtbKEfKuyXGCu36+3LMQUozc5BciW8t6HTMVaO01aufnq3GA8pm67NpH0I2FY5QU/FTRUgUxt/JpsOebC7L2ZMHRHihyLEVbHq3XxT5Y5LR/WsNLoCAwgI9IGC/FqAppOK9rV5ZNBFu1gEtyhJToaQtg5vvGIs1gSb8Gh0muTpzb0qd38B/faj3/CzQxXRNeVZLNWro2nTYetHs+7u4WzlT4GUrniGASjpBBON6nTV4aqmU5oei6BiRuDG06txq6LqSGEISXGsgz2i09m6ir82dwW7RTrhOetl6LN2EPxTUsolHWhujAkVufLNNUxExcdEWj0sfht0PHsWsdXRk171znNZOjMh/Ru1grmy4+fFSi1Zcp/Kthmh6Yko7bdBg5BbEf5u8JUcxNIKgGmYCr6g90VnAXBtDPS4mXrhx718o2fZAkrftTPB6zwSPJo+GpeZ5F270UWfT89dG/qyAO4b16Bimozwxe8pyoNEvO3EMtNqR/rx1jpRpDSOEfbuONr8+qEOFF7mALUg0MEewa8YyEgVGFdTJmhaFETsKG0Vd3bkouvu0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(10070799003)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(261022105027099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WU9OSWN6UWIybXVnNkorLzZzd1VydDRISEc3V0JncTEwZm9ndlNwbllXNTVC?=
 =?utf-8?B?WHFEL3VuYlQrRHlBRkxsYXVLVmdFelBSZTVrUFdONFZmaEw3QTY5N1RzZzVw?=
 =?utf-8?B?QU5VbFE4WitNUjFIUmpkZWx4a2pYdGpDSU50RUYzWDY2RmV5WnRjdlMzT3JD?=
 =?utf-8?B?bUE3cTBWbDU1TThwa096aUZ0Y3Vld09ETTdndi91ZXpJWGFBT1VMYTUzYWhv?=
 =?utf-8?B?cC9JSytxa2NpMitIQnA5ZlRGdUoxb2VhSm93a2xCSzV2ZEd1QzhHQXFvT3dJ?=
 =?utf-8?B?dXdPSUFqTU5ic3NhSGR2MEJnTEs4K2JNSG5QMFQ1aWQ0UHczOG95RlhTcGto?=
 =?utf-8?B?RWFTK0RaZ1ZSNXlIeEdiV3JjUnVaUVI3Z2p1MUxCdTVYWlZlUUtwczVOVFA3?=
 =?utf-8?B?VXlLb2thcEZuYmk2Z1BXbFplK2daTEtXeWQ0dHJDazhGclgyYWNXZmhwUk5t?=
 =?utf-8?B?S1lZekdqd2w2Y3RjbTVOaCtrN0dmQ2RVclhQWForRnl3WXAzTnFiTXpHbGNq?=
 =?utf-8?B?eWd1YjNZWFVDem9WM0xKY08wcWR1eWxLWnFTMjV4RXhuSTNGU2tOcWZHRUdG?=
 =?utf-8?B?SVZsRCt2SGUrbWVsT1BFcTIyek85S2NsUFVNTStUMW9XQXFkcCs4YW8wcEhy?=
 =?utf-8?B?S0xKN0RGQTI3RHRsMTEvWlVoRjZNTVBuZU0rU3Q3VS9xM2JQZjZ2R01rMHRU?=
 =?utf-8?B?UUZrZ1J0SEJKMkdGaXpjQlBQSGhZOHhzSnBrSTRFNHBtdW1PWlcwWTdIenMw?=
 =?utf-8?B?LzJibndtYit0WXovenpvYVZ3WWJTdk9NZlc0WGxyUmt0TUZ0YTZWMUFTMjJp?=
 =?utf-8?B?ODZtMzFLTHh1VUJvOE1nUzZZTlhxS09pSFhyV2Y0eXlKc2dJc3VvdkR5RENF?=
 =?utf-8?B?c0hLbzBLd0ZkMVFTaWNqam44djdIRlRBWXhJOC85RnhSQmJDZDZCTWNrc1M1?=
 =?utf-8?B?K1ExSUkrT1pTanFZVjRwNFREYjZFY0NxekVGZjduT1dEUThMVndCQVkrNzNZ?=
 =?utf-8?B?Qmh4a1IwVzJNODBqbWRmRWtYS2hBemFzMXRRVExpc1hsQXpWcEdCMGdyTjBu?=
 =?utf-8?B?TEdFQXJWaTF6REV4YktSbW1ZN3Z5T1dsR0N1UTVKVEYrRkRlUjUrSTJDVmZ1?=
 =?utf-8?B?UDJjeURJMGdkYm1kbURVYlR0V2ovbGZsMUdmc2w3T3FKOHdkU0JDemdXK0s3?=
 =?utf-8?B?SzU0cUc3TmYwbTVPcXlybmUvbW50TkRMVHNZY3VXTWZXeXVOT1ZRQW1hM0lL?=
 =?utf-8?B?UEx2dTRlL3VyVTVpbTdPOUhYWVNtYnJNdWpqTXNRWXNvOFdhV0w5WGpTdFYv?=
 =?utf-8?B?WURrNkh6SXVUbWFNV2Z5NUtlU3F1cUtZNS93TVkrWXFOSVVPZk1LbFJpYXFM?=
 =?utf-8?B?S010em1IY1NLeEh2MHdDZGNOM0lyUVU1OVdBcmJmMzJhUW5FVmdrWWFTdlBn?=
 =?utf-8?B?a015bmJVU0NUV3JCR21OWlVQTVQwMXNVK21JSUprdTVUcGlPNlhkU3lxS3Zi?=
 =?utf-8?B?OXNQTHkvSTZxdVJTYWI0NmlXYVhrTXJQNG1NMGVubjVkRWpHV3hLRXVtVi9s?=
 =?utf-8?B?a2pMN1lISmxTdW5wci9jbndHWDJJNnhrbGI5MGVHUHQvMEVaT3JQc0dQZVFO?=
 =?utf-8?B?WTZyM1RwL3VkWjZuRDJtbnZZVFFsaUNpRm12cHFXaEgrOTJJbkxIZnVEYW8v?=
 =?utf-8?B?b25JZElTRHIzcVNFdWV5WUdIekFQcGRzemxmYkYwMHRrZHdnSEltckFRME84?=
 =?utf-8?B?ak5YMFlTekxIRTM3Q2hIQmpRRTdodFB4ZFR1ajBSOVlzZHYxS3Z4aDdhL2FN?=
 =?utf-8?B?cUg1NDNRaEpJVUJMWC9xVjlzaEdOVWlrOEFhdGhyUzNiUzQ2S0hIQk5FbGpG?=
 =?utf-8?B?TWxLYXV4ZUZvWHVpMUd0SklRS2YvVEFvUkdmZlRXN05wVmJOS1FtUzduSVQr?=
 =?utf-8?B?cStmdzc5c296MndyeE5sVUtmQ3JsbGZ4cFhLRjNDSWhzMCt3RDllRVVJUDBy?=
 =?utf-8?B?UDg1S1M0R3lrY2FMa2l5TkN3enRhZms3MXpDNGl4V2JsWGR2bm1GVEN5a3RS?=
 =?utf-8?B?VUVrR25MWWVKdk1VVWRnenhvam8veDRJa1l3MDRaU0pPY0RncVI0a001ZHRu?=
 =?utf-8?B?clZPLzVmcHF1eWdWVDg4RHZ1UncxNXRJRUNLQXpQZTRJNzJ6aFdld1ZOYUNS?=
 =?utf-8?B?VmFPV20vLy91MHZLWGhxVEdVTjZjdDJETXhlL0lpVzZXYVcyNEJtVzJxa2oz?=
 =?utf-8?B?RVF3dU9XZHp1eTRpbEtYNS8xTE1hMml1VXE3V1FBNDlySUsxWjNaU1VWYkpw?=
 =?utf-8?B?ZExraU9XTzVqS05ydHdzZnRacWwxRTJsVTIxaUU5OUNCbXpiOGYvSHBCMHA4?=
 =?utf-8?Q?CrUayredfWVUz2xCKCgHHIcyw43QXNsVUI4gO0rLyndD2?=
X-MS-Exchange-AntiSpam-MessageData-1: iX/47OL/YoYrrg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 846fd3bf-0a29-4496-00a1-08df50ef8071
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:42:49.4427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RZCLirBmP5zwf14JiOt4d/ILgTVxPo3nouCmsaglGe2ZuUQ+lLBhYLasptHzlijLk+6uD6mDY3gQbRYklBOreA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6353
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 5:28 PM JST, Alok Kumar wrote:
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
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---
>  drivers/gpu/nova-core/fb.rs              |  2 +-
>  drivers/gpu/nova-core/gpu.rs             | 11 +++++-----
>  drivers/gpu/nova-core/gsp.rs             |  4 ++--
>  drivers/gpu/nova-core/gsp/fw/commands.rs |  4 ++--
>  drivers/gpu/nova-core/vgpu.rs            | 26 ++++++++----------------
>  5 files changed, 19 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
> index e4ff5c4d35ff..fa7f285c44b8 100644
> --- a/drivers/gpu/nova-core/fb.rs
> +++ b/drivers/gpu/nova-core/fb.rs
> @@ -295,7 +295,7 @@ pub(crate) fn wpr2_range(bar: Bar0<'_>) -> Option<Ran=
ge<u64>> {
> =20
>  /// Computes the number of VF partitions and the WPR2 heap size from the=
 vGPU state.
>  fn wpr2_heap_params(ctx: &gsp::GspBootContext<'_, '_>, fb_size: u64) -> =
Result<(u8, u64)> {
> -    Ok(match ctx.vgpu.state() {
> +    Ok(match ctx.vgpu_state {
>          VgpuState::Disabled =3D> (
>              0,
>              gsp::LibosParams::from_chipset(ctx.chipset).wpr_heap_size(ct=
x.chipset, fb_size)?,
> diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
> index e4db5ce47316..debfc8089b2e 100644
> --- a/drivers/gpu/nova-core/gpu.rs
> +++ b/drivers/gpu/nova-core/gpu.rs
> @@ -53,7 +53,7 @@
>          Timer,
>          TimerState, //
>      },
> -    vgpu::VgpuManager, //
> +    vgpu::VgpuState,
>  };
> =20
>  #[cfg_attr(not(CONFIG_KUNIT =3D "y"), expect(dead_code))]
> @@ -335,8 +335,7 @@ struct GspResources<'gpu> {
>      fsp: Option<Fsp<'gpu>>,
>      /// Timer state - contains system timer offset
>      timer: TimerState,
> -    /// vGPU state detected before GSP boot.
> -    vgpu: VgpuManager,
> +    vgpu_state: VgpuState,

Please keep/update doccomment. Thanks!

>      /// GSP runtime data.
>      #[pin]
>      gsp: Gsp<'gpu>,
> @@ -436,7 +435,7 @@ fn drop(self: Pin<&mut Self>) {
>                      gsp_falcon: &*this.gsp_falcon,
>                      sec2_falcon: &*this.sec2_falcon,
>                      fsp: this.fsp.as_mut(),
> -                    vgpu: &*this.vgpu,
> +                    vgpu_state: *this.vgpu_state,
>                  },
>                  bundle,
>              )
> @@ -495,7 +494,7 @@ pub(crate) fn new<'a>(
> =20
>                  timer: Timer::setup(dev, bar, spec.chipset, fsp.as_ref()=
)?,
> =20
> -                vgpu: VgpuManager::new(pdev, spec.chipset, fsp.as_mut())=
,
> +                vgpu_state: VgpuState::detect(pdev, spec.chipset, fsp.as=
_mut()),

Is there a good reason to change these names to `VgpuState::detect` and
`VgpuState::query_state`? If not I would just leave them - we have a
bunch of other usages of ::new which do actual work, so I think it's
consistent to leave it as ::new.

With above changes:

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
