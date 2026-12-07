Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978FC606A69A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ivcW8x+B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 084E310E851;
	Mon,  7 Dec 2026 15:12:10 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020091.outbound.protection.outlook.com [52.101.195.91])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5085610E851
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:12:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EA9jveUQx+ylQABvM+lgUtc/DQ9++6TZhS+Ydb/L6WPELhE9/sn4wQjjaD2SLzai8Ft6/9wrUNNDNF7RAh7J7eoTzwxnbsfDVM+WyAzfmthjtvoK9heBVBFG46K4AfXvdntTUa9tkQUqfIKT944mMvtmszqzFq/jftOkq/gUyrNv1JKQlNTV4h27fOl8OHiVJVaHpyDpYWyY4rSy86mQiD8ziCqhNWQlvXCv1gh74mZ3MyL4GeW3dEf35wTdE7ehO93IRTDcb6yukrvrWshAllJ7cJvHL2qg+z79AB4c6hOnjXO4K4a/28KIs/WwNf16wcBJNKscK1T8B0QUjzW+4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H3hwgPrvBwDB2mYkLnBeCNqZ0AVQZIz3AGiA8VTPTvc=;
 b=j2f1QE/hVDlWX9sVjVdcdIDhUIy5ybb4+G8aKmClSsmJLASKoEck+PlA65BtpBIlxR4wAEwMBcoF2pC/ZSiM0BC7ZxrIt6CtyOYsx4TRyESpqKQFtyJX8EvvopPJFB+JiKJoxp1/lY+bQjJ25DPVFtB5lYEtmA2EAV2e3CwJPePHrrY6PumCm75Tiji/4DHuN/3e/H+RbAD/cOmX5yr8SsshrcApRWEhjouyU1yxtWDfw6RLuRIWmfV8uiic5U4t0HGKPRlhE6MHIPTNwwh3cioNtIsYXTqFiGNKGV+xraxWJ+T3U5endBRCGa66iW8b4i6HdvsSduyl6inIvRMmAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H3hwgPrvBwDB2mYkLnBeCNqZ0AVQZIz3AGiA8VTPTvc=;
 b=ivcW8x+B8417rMIQQxr8m+RjwZRXy4x8timfAk/5aiES0evtCNm5K68lKIDo3J7rt9be/dyBxm6Rx5xmpgivoRQChiqk6Wa/hVBqpJEuFkR6NiOtGWFtG2ARFyyfz2xm6WQiXo80Qn2BNmRj6XNsDi/5GmXYsZfo84iHNztN7h0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB5830.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1ac::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:11:58 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:11:57 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:11:56 +0000
Message-Id: <DNELID5ZT1UD.26E0982C7B7ZG@garyguo.net>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Subject: Re: [PATCH v5 3/4] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: "Gary Guo" <gary@garyguo.net>
To: "Simon Song" <xinmengs@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-4-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-4-xinmengs@nvidia.com>
X-ClientProxiedBy: LO3P123CA0019.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:388::15) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB5830:EE_
X-MS-Office365-Filtering-Correlation-Id: 347e1c46-2432-4e91-0cf1-08df54746f58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261021121427099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: AUl+BNrQLf6PQV+YzrFgksk9h+ELlBdOtUVtCd0BK4XI6Caao8nYwLu0M1HuegVOOc5QovO8xLCAufEO/5zKCWbhgL1NcP+0A8szNX0HkuCPMLd2Q1xffEDlFUx4dl1CJMEPB0Lo07Yd5hIM1kn6HxUnpqtRVsVYrVf1VJoSwScBSQy1ZbJ7vo850KF4/tLi7ek/7tJmdabNQb23mG7cJ4q1MYLzq8p0K51rtejvr61iLXQM6AUDOVszpzdlP9Fmy2PX3Qv1tr1nXsMhqmVqfmGrwbvJDAot4ZGHUXUPP71KtMXfm9/l+RYf1m0mUIDe4FgLj38JINZ2hyT1yWyky+CEn/0b+4MaqNdUgVVRID5kftvrGqQjOaDEIsWB+gGiPenkx0SJUOTvzTyDWoOc2wtAXJwvJhU/8x9qU3BzfHVBdBpVXKiHmhowhgsMJ0GtDr0MWm51j3IF0R4TuIWbd+Q3rWAU6Fe+bosJSZQoBdC7ACRVmAKTU9dms5g/3dcO9LeL90gqyfs0kk3SwH5D6DflFFb3BOozvJmHuAVm5/BRhcRlgt7kTEvr1aDe9ZFt3rWvDAhn1pCADWRiAPXyprcmcc6WW0of8NyGGLUuPY0VDIZHSd/QTpupS9jYUroFnwkJHTYXYpsd+uGhseb3I1bsHavIxkRHjf1leUaSsLE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z3dENHJCVTJ3dmtWSFp3ajRyWE1odmVjU2NpN2paWDM4VysrbWZ6OWV2U1Qw?=
 =?utf-8?B?bDZvbEwxekllVGJ3bmVHSTJmVS9xTnJtbVp2bllwQzJDRTRYUnhRaUg0T0E2?=
 =?utf-8?B?U2tYSlRRc2p3c1YxWGRRYjJEdXdoYldjN3FpSHlKZnpBYmIySUNDTHU0N3Mr?=
 =?utf-8?B?YlRlMVh5Y1lFVk9RUzZnSTMvYVAyalpkRzBFeFdHOExUVlB2SlQ5b2dzWTNY?=
 =?utf-8?B?VXpGYWNGVUpnQXBnOXRSSG15UEJpSTNYWEpJS1ViY0JvVmJ5R05SZlV1MDYv?=
 =?utf-8?B?cFNBRlo1YUlIdHhyRkVWTlVDN2ZLcXN4R0EwVzNFYmQ1WVJmRHZXQm1QdmNk?=
 =?utf-8?B?cmVLWkFvcHVwbEJvQ1dZbndmZEh1Ui9XMGZxU0FXeUZMWm1iR09oSTBYbDdv?=
 =?utf-8?B?SVB3dkZxRDFxTSt2RXFsL0ZnbXp1dFBnaGUxckEwT052dG5Bc3JUdzhoSVVP?=
 =?utf-8?B?RU1RdmN6TkkrWU1FbTU0ZXlOSE9oaXJaeGhsUnpUVFQ3ZCs3YkcwRENDZXB5?=
 =?utf-8?B?RWhLaVI1bU1IMWtSWnFxdTJoaHNUOG1HS29TTzlySGsvRThNS0cxQWxhQXY0?=
 =?utf-8?B?Ykl0elhVeSs3dFlkTGtxWXNsQ1d5bSt1am9PZGRnQ2JoUytmL2tOQjA2aXRy?=
 =?utf-8?B?Nzh0eEVwTkNpSjU2OUwxR3c5VFlHMm1qcEdDWWlVYmVSVklKOXZVQVFHMlM0?=
 =?utf-8?B?YUVwdDhZRHhCK2NQdnF3UlpMeS9WNWZPZmZ5blMwMFJPbC9DT2xVQk5hR2lZ?=
 =?utf-8?B?djdMQXVueHlLT2VBRG0xRUs3U1VyY2dFQWg3TWNyWTk0b3ducmVnNlRIY3ZT?=
 =?utf-8?B?a09GOFlEZmFJOGVwWDQxOHl4eTZyVk5JK2pwVGtlaWl1WW9XVG9pTlgra05S?=
 =?utf-8?B?ZTcrRWdhTTBzK1RKUkpsSmo1SHVpaFV5eStyVXR0N2JrSzJsdUZaREhVNFRk?=
 =?utf-8?B?Rzh5Rk14U05hcEJ5NzVsUnI4eXB2ZlEzejc3ZEsvc0V5UG9nM2RZNGl4VW0x?=
 =?utf-8?B?YnVjcFZScDZTcThuZDRRRWxJV296SVptbC9WNlhTYTNjVmg1TFdIRGpkY3Vy?=
 =?utf-8?B?aUd4K3ZZcVdCbDl0RitTTDhJUXk5c0tjTVhKNFNSdmE2VmRBdGZpN0FJc202?=
 =?utf-8?B?N2tTZkkramtRcDR5azZJU0xWT3JKWDVwd2ltVDJ3NDU1RTRGbmxRTlBxVUM5?=
 =?utf-8?B?eEdRSnRFQ21HRUxLaUlsZ2NJZTQvNGFheFp1S29HMjdkRlI0VzlPeVV2ZDNN?=
 =?utf-8?B?K0psdlZhYU1ONjF3YmNZVkIydzkwOFowZlhBdkxibDhMRGFkbmtWZC8zejcz?=
 =?utf-8?B?NjVnRVAvSUVSb1NJRGg4UXFLNEdWMTRZcHBUdVkvblA3Q2RMMGpqUWpkdkpp?=
 =?utf-8?B?ZEtHYlFBOUxNMktKU1gyKzJxYmdwRE9RaEJCbWE1a2RNbkFjSWJlSm1YRUZp?=
 =?utf-8?B?b05BblgvODdycExmVVErUkFTUWhiTVB4bEM1YkNGdW9SSldwTmRtUUlyZnF5?=
 =?utf-8?B?VlpLY0xtcnJSQjVBWUVMQ0FjUi9TWE10UzNqSU0wV1J0dTcrUnZoR3hxanN3?=
 =?utf-8?B?alY0VUdYWTd2MHp3cEp5T2EzU2VQVFo3czdCUUhGeXR6SzZPc1NBNVhDRW1O?=
 =?utf-8?B?bDNHcDhQZ3p5aUd1WjR2RDhaN20yZ2hJcGtneCtXclRHZ28zV21vL29jOU5p?=
 =?utf-8?B?ZXFmRnhtcVY1ZzRZb3IvK3M1T090UmUrb0FEMmtFcG1sbWx0UDdEWGJCV21U?=
 =?utf-8?B?aUNicTBIb2tuZC9ab0xqVm1yTllzcElHMDRYQWpaald0aDA4NjNQcmdiVmZ1?=
 =?utf-8?B?MFZLZ3VicXRtNUcyZjJwam1YeEtOWFpLdG4xdUxqZUZPTjVzM1dnSU5Qcldm?=
 =?utf-8?B?MjlGaWI4SHV6c2Rza0xwMXVjNUozOTVyRWVKUDBHbEp2RXV5WCt3NXZiYjV6?=
 =?utf-8?B?OFNIZm5OWUdtdzROOHhnRXFiVWlONGJxdTVyenZ0dS9KczRibzdlR0NpdGQ1?=
 =?utf-8?B?MDdSTUxJM3prQlExMUhVMSsySTJRTXZsWmlPendhNmlJelhwYlQ3cmVaMklD?=
 =?utf-8?B?aWFwMUVYM2JHaHJMbHBZU09jaEVML044U2x4NWc0V1dYTGlMK1VlQU1rcThE?=
 =?utf-8?B?MWRBTDMyUmt6c1F4Vm5mT2hRVUl2UHlPZkxrTWR3QkRLOUJVVjVrekRob01T?=
 =?utf-8?B?cTBEUlEvaHNjMU9qcFdMUEwrbGdvcVpFNks3NFVsRzZLdmZrblF5c3NXWjk4?=
 =?utf-8?B?MEhjbjQ3ZExHUlREbzdmeWMxMHVCTU9HcGxLVlN1NXdpdXF2R3pTNzFtSHh5?=
 =?utf-8?B?UGhpQWllWUJHVi9XN0ZnTmRiWlZhckRwRk9MVHdNSnU2aGZRUTFoQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 347e1c46-2432-4e91-0cf1-08df54746f58
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:11:57.2396 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wW43LkgqRsZ8v8Payx+DfuYtkfRowDOeVn32Qd4a6IUXKeDyb65NJXuv/pdX6LvY/UwkHzgZdxUlayJXpXoaTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB5830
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

On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>=20
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/mm/virt.rs | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)

