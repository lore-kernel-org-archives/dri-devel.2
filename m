Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E5E606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YMX1KReM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95B491122BA;
	Thu, 17 Dec 2026 08:34:58 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EEEC10E9A4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:34:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VHJmhxJnya5s6xCqiGCn44yVzh160CMfrCUOnrqhaoqewCioeoGEntfMUFfNLq9jkx7YX/OhYo2I0D6Th9M+NBHSWELRJSDaWKxmOfo5BTQAzMP29ifHv8mQmnjdzPGoW/rWLa4ZzFz2JREwxoxwNPkHZ3qQsLs+msPbFT45wY8jqDsJ2DJmgVH8Apm/2HOofjFPJI4249XOnzRSkvlpV/jWl5bTlaeFdpy0tQyrt4wQp4uc7IZp12Jwbzk6WAhO0UGzpC3k5TKx2poBnOoezjLi54lSKIp3Kbxdg6o3QyfytHpd+RHNy0IDpRa00ODwSdY8ChSG7/SnjEYr+0NmPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=xLiV2xLGMgH89J1D8UP5EvJwhqcr6VJZGSDRzbhmISqFQHb8Xx58SRV2ry0NgKGLROD7jD5e1XeC6aI7eRr8Kg0kv2yRVR2M8o35b6sUecOpDTs2is4uhdF7XjWP95HW1YMBzZ/SnQb0KgGJ2EotABXyaKy2l7YvJ4iNG1TfJCgQaMP6UMLqSKy827V6lfTu5jIZWYzULxM+BRSmhPkhlE9v57Px4we6VS3cbPfsLe44+lswpCKDD/na0UejqusGXYr7J7GlefDvXtaO03kh1QS3VqfGa6YyvOmA0DoIrhjgME+zeNMtfgz6gJi1zN0+3nOdCVLKPkui/EfgahFreA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=YMX1KReMUD6c9v/kbms+B6P0SjTN6Dt7dZjFbbe7zt0EkdBnMVBcNs+/zq2E7Nrr0wSMmaGKykJRmtPaiNbauPDErJx24+1HXbkIB/6/jYxH1FBYpOVfGdidKQnK5M29yM/xqPEdcqoAO6vBHvlfrUj1T1oJXZm4gBisqCfqqEQWtLIn2juIYQ6TKXecWbYoWFAHLCARGqrqmutQchJ7MBETb46iqdYJM0zaL8Ugxf424XqlUeEoC6m3bMGjg0ZE+4C0icR5k4MJDdONbAfhTWcRENJhSETZGItuEmsbXDHMwB/RqWW2HjXLDMBdr3QXGPCNgW7bEMPcB3WMxJrqCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:39 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:39 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:28 +0900
Subject: [PATCH v4 02/18] gpu: nova-core: gsp: nvkv: add const constructor
 for Key
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-2-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0321.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 09e84e44-2a25-45f5-6111-08df5c1896a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|261026121527099003|261021121427099003|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: mm0lLEBx3BizXYCdk896HCuATEgJ5PDesZ9h0Q242nhwCg0aRD98c6pOH1ZoIjhnPj2xFYuz6amHetxept/beQU7fhOXPzMHW9vqaIPcNInQlsrnCtw64AkNa3Xz6YewbD9zToAV/rxLHmbVYuTUZl62+nh62Jsg4miFxN5yPa4eaQtztPM/kxLfj8XzHJhtPNBveUJVaKnZNvaWs6waGTKXfME2LdK7YGOcXQAx4Um5jHYRzrODVqPhHk9XUl+DUMFNARnN8KPjpFHqwBnsd0axPecOo/l1nqAGXtACh4LVDzt34mTZRvDVQXwhlXMD6yz+QNxWyX/+w/Bk0ilyclnPtzj8/HsfjvR3Bfi51sBYQ6V1v3t6O3gMgME63W8wf1uIUmklMoFZaTevsyj8a0zkk8970kNGhJ6USlHE5PdvP1yoAcKQxJZaIoE89B0/qMK4kxVxkK88DeZ1oFRCpEjHtYQ1pT29kPSxgIgynttx9flDQdgZBraamPD6kS2U8JY07tvsxKdG5OrvFwssABfuDBP1L9XCPqPma9PdI14bK2lTn5YdrH6i4bvvktc38ZcHa+cVKKYJpfBWc8uLjG9BvLXjPHyZh7A4HyFkv0q5k3w/94FgcLCtS/jcUykSXEqXhNPhcRO/F0QfK2MxmTQbHVNPQHMQkN5iVWf5tvl3GPs+FaKTRro0uK60DnSI+idUxG/H0AMabNKfEiraXg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(261026121527099003)(261021121427099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tm84UWxsYmVJbG9ObnRrdWRwMmdUZCt4QmowNkZQWk1yM3k4a3ZVWlVucFE4?=
 =?utf-8?B?ZzcyNGN0cmhzeFNSOGJmQXRuckpMbnZPdk5ZWHlCOEtiaS9STE4xeXBmSzZX?=
 =?utf-8?B?d2hEOHo5K29pZGJiMmgydjZoTGd4dStRY1VWRHZPWXhKcEtLd05EZXE0SExT?=
 =?utf-8?B?OFEzcFVpVW82T0pBdFpNUnRSekJFZXZDMG5yWVg3TGZ6S2wvdEROOFlRL2dU?=
 =?utf-8?B?c0NCN2JOd0JqWkdXNWw3RzNxSmNLVTA2bFNTL2h2bEFJSUt5Zm5kazRzNFF4?=
 =?utf-8?B?UU5ZQzJoVTVCS1lUK21MOWxDMkhlQW9WT1ZTVzRMSytKQ3RHTFk2VzdkbHd1?=
 =?utf-8?B?ZWVHMWhYQ3VjNFBINEFZenpNTU1wRjFTeWoxUGgwSjVkYWsxTEFISmN2b3h3?=
 =?utf-8?B?cVpDeHZIeDdZaVpac3BHUnZnSlJTaGdsRVNrN1dIekd0S0p3TThjeVgwWmtL?=
 =?utf-8?B?SVZMSEFGYXRPdWtpWVpUaXpRclUzRStEVzk4YVF1c0NSdWtMQUpFRWZnWjQw?=
 =?utf-8?B?bnJ0dlVUMEI3dWVRbGwzdGFJS1FFclM0V1dQSU5vWW96dmdER3Y4K3d1SW9T?=
 =?utf-8?B?N0lTSWNBU2syRjlrYWNGc2hyK1NCNEVaRTdvRG9VekUxVVFOc2pTeEpsQWRN?=
 =?utf-8?B?dW1MVVZScmhLTHVDVC9nckdKbDlaTkVGSEgyQUx4Q1hmdk9UM0t1L05jY3dU?=
 =?utf-8?B?Y0NkZGw3dyt6VERkQXhqMFZvbXdEUkthQXFNZStlaEhjOG5nMVEyWG4yOGJ5?=
 =?utf-8?B?enhZRXlwd2hVQXdaQkpwd2YxSFhWaGloYXpXZE12SXF0N3pqaWZISDd5d2hz?=
 =?utf-8?B?STFseG15QVk2dW1Gc2RLMUVOWEhFUkNtb1dnTmxhOG9IUW5xSUVrQnNwK2ky?=
 =?utf-8?B?UkZlTDhXTHd6YXd6Q0cwTWRvNm5rclJiSWI0c2s4L3RiaWRVcUF5cVFwejJi?=
 =?utf-8?B?eWhNUDlrZjZadmtNcElIbnRSUmtEcmdyVDNZZWVTRVg2enFGVE5OT0NVdzBm?=
 =?utf-8?B?WXdwNTgraWdVQkE1YU1rTmJ2cjQ4U3p6Ky91ekRFbGdZZzlLcXpQVG0xZnk1?=
 =?utf-8?B?Wi9IeHY5SjUrRFdya1JvckxMZ0xNQ0VrU09TQUVoVFVabE9ORTVodzB2aVow?=
 =?utf-8?B?UTJrcVUwU201bldRQjNKa1U2aFNkSkVxZU0yUGZ5V3hXaW0xY2dZOVpLMGhM?=
 =?utf-8?B?dW12MEhrN1ZWWkUyckhWUmI5cWErMzVHcjRHOXNMUTFZZ1JVNTJDMGN6bU5O?=
 =?utf-8?B?aU5CSVgzUFZKcGVZTG1uYlVXMElOTzZOdkd2N211eWU4eXErSXRMWWZPeDNW?=
 =?utf-8?B?ZlUzTTJzaFBneEZRQ0plTGxyMHQvZDlmYjczSloyTXVkMVZucnBCZFVZYWMx?=
 =?utf-8?B?Q3A0S3pUM2dYTGF1b0dHR3N3ZnMybmhZd2lEb2pmbW50eFk3SlREckVLdEhC?=
 =?utf-8?B?cllUeEpjR01BdklRWElJRjVJZHpFekQ3N2xpNXZvMnhLZENwVlZmNmJhTUtM?=
 =?utf-8?B?Ujc2ZlRxaFliVW40NDcwb1hoRFd5ZmNEb1YxTjVzNndXWUFybWpzTklMQUR5?=
 =?utf-8?B?ZTZNR0xUNHZhN3NQNjgzWEdNU3pRS3FkNnNBaXRQZlQrQnJDSTV2SE9OdEZQ?=
 =?utf-8?B?NzZTZ1pKM052NjhQcmhkZU5SM3JHWitzeEN0bVVESnJISWtoR0lWQ3o4ZS9Y?=
 =?utf-8?B?MzNyNHpxYTI1Wi92cmk5cDRia1NBQlgzTlVBSWNTNkRPSDJsY2R4WXp2b3JM?=
 =?utf-8?B?OTgrTkR0dHRZRVlsMDEycHRlRnREM044NGUvTllvNlhlK0Z2ZHd4QURzeWZq?=
 =?utf-8?B?VUVmeUdPSEl2MDVBN0VGMVljZktlZU03RWNKazZuMklxVFo4WE5TazhldFg3?=
 =?utf-8?B?M2hrNXIyNHJSVkVXUEw3ckhVZCs2ZHJTZWxGSHdzNWpNYjA5YmRNYmViK245?=
 =?utf-8?B?cC95UEF0dkdnamp5ZWx6eWN5WUU2Z2JoOWhvUXNqU3Y1WWZML1BFK2pWK3ZK?=
 =?utf-8?B?bFVvdjRYbnJhZ2hrRlNuL0Y5V1UxZzk2eE5TUUs4M05GYkFDVDFXLzZOU3B3?=
 =?utf-8?B?RGR5b3Z6Mko0aDdhdjEvWkZGRGhrVUgxbExJUEliaDllMmNTWEc2OGJiNUN6?=
 =?utf-8?B?ZlJrdGpkZTM1QWFpMzJmQXFKWTRlaGJOS1NCdTBISWtQK1RTV3YycHpFZlZx?=
 =?utf-8?B?dk1oVG1vRFVaRWdtMHlLNko3dUtid3BUUDlPTEdzUmhZYklQazlTd3VzeW10?=
 =?utf-8?B?K1lQemxtNEpSSWpTYXpIUUxBVllDQlhWVHgrSEUvQWVSYWx1bnpNeHZ3WFo2?=
 =?utf-8?B?RXUybHFmd0taVmpNUktiT0xyaXppSUYxSTMvajdxOG4wQ1g5Y3R1VGlQSG16?=
 =?utf-8?Q?v+oND17y+axDXExccQz5I+tj3RsAj2/kBve3h4UZHTdOm?=
X-MS-Exchange-AntiSpam-MessageData-1: 2dBEqwcvMh2qkA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09e84e44-2a25-45f5-6111-08df5c1896a5
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:38.8423 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ot4N29UWMz9lK7tRh40X5BRCmare8MLWel+e/hflyU18QoAhybyXbjQJ7TkHkwg3IFbbUj9lWu7t1zWNd0sFYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8234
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is useful to be able to build keys as constants, which the `From`
implementation does not allow. Add a const `new` constructor and use it
where relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/nvkv.rs | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index f81a9e60d89c..5338ab323673 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -50,17 +50,22 @@ impl<T, const KEY_ID: KeyId, As> Key<T, KEY_ID, As> {
     /// The maximum size in bytes we allow to materialize on the stack while
     /// encoding or decoding a [`Key`]. This is checked at compile time.
     const MAX_STACK_SIZE: usize = 32;
+
+    /// Create a new [`Key`] from `value`.
+    pub(crate) const fn new(value: T) -> Self {
+        Self(value, PhantomData)
+    }
 }
 
 impl<T, const KEY_ID: KeyId, As> From<T> for Key<T, KEY_ID, As> {
     fn from(value: T) -> Self {
-        Self(value, PhantomData)
+        Self::new(value)
     }
 }
 
 impl<'a, T, const KEY_ID: KeyId, As, const N: usize> From<&'a [T; N]> for Key<&'a [T], KEY_ID, As> {
     fn from(value: &'a [T; N]) -> Self {
-        Self(&value[..], PhantomData)
+        Self::new(&value[..])
     }
 }
 
@@ -80,7 +85,7 @@ fn deref_mut(&mut self) -> &mut Self::Target {
 
 impl<T: Default, const KEY_ID: KeyId, As> Default for Key<T, KEY_ID, As> {
     fn default() -> Self {
-        Self(T::default(), PhantomData)
+        Self::new(T::default())
     }
 }
 

-- 
2.56.1

