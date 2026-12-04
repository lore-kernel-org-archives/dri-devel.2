Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3969A606A337
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VMq6E29E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9722710EC34;
	Fri,  4 Dec 2026 16:32:59 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011024.outbound.protection.outlook.com [52.101.52.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6469210EC25
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:32:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BKulboVZesX1yVtO2UKLU0yfLSOU49KLepowOIlKskb4JqIhEIGwYlsDQuOEoO6p30gBkocRODyZvil43IIKRzwp7P5TXgpaxWBpKqGUiDvItF8BhZ9KCbu0N35EmJCrbnhy6omoDwyFs0BdMZNo/fkhGkIr9yWlDTMS6MQ0mwuz7DmyXyMnruIzl3U6B7UGBbKooExIojPzPzWxM0DxtXmK046lLMqrl39703PzU8M+ct2qQjjFhBxynnTZa9xXppNAaD2kFvSBuyyUyO9oyBZHnTTtwoVULp78pmmdVwfDYSyh0u/G82dGA8Xpp7brXrbtNFHVzIO3+qmtO8aRnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qNkuiYCKq+E3UYfS5971Pw0CNVxZjUU6W1VedRFs78w=;
 b=Cz46KeA8XET7RszWCZc5oXwVj50rh5rggTqXtK9SEnjVQvCi75V3t7KShmy/I8FLsBGuP2Tzh/UOxwaG9F9uS42xbKO3QrNnzpzu64JphWU3+0XQB7ziuZqv3dEOTSs4cl4LKvUguAu2h0LR0j7YUHhkMVGv86yeK5JWJAbeDSeowl+x2QES+USL6AiFOJM0l1gTV5TBU87uxDHuxyJsZQyrxfhJ5Kc+HVCaBGfSZpi6KSmpxdNJ/USb5pRANqFG3XC395Mr0HjVnfdeOJy2zOsEtffup5M7Zzsy8qkbld/TEVf4IlQ0zfwg9YIqj+eEKPApC0Z+34K44CTONfizYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qNkuiYCKq+E3UYfS5971Pw0CNVxZjUU6W1VedRFs78w=;
 b=VMq6E29E9jpppaTeVyrEDxnmPGz2a6Q5H3UeXZMRPFnhANAGxTEzHsgV6G5BYEwblg+in+eYOZtzf7D9aKk1p7LjlBr7nkTBbBmIUlB/0Ts1FNlGs19tpI6mdTwOw+/2Roj3QSAsbDjWIiHZ+QzFJqF5xoFrpIkRTbNHRyTpEP+Zwyd7oGA/GDs3HkoVkvFwxNFNrFQsfzoStnJ07kWe20eOiWLOziqG1mHRtjLVWTz8cKrZEEciidSPXKmEoytY3gBnLv2+xWqbOvANXv58Ev0MLpAoZRgxqMUaIbOz2Ya/DiqxDEeD/h2Q8AJpUBOSTJ8yYbG4CDycDxILLOIP9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by IA1PR12MB6212.namprd12.prod.outlook.com (2603:10b6:208:3e4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:32:48 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:32:47 +0000
Message-ID: <acc245fb-6fcf-4222-a30a-557a3d6601bc@nvidia.com>
Date: Fri, 4 Dec 2026 11:32:41 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 05/34] gpu: nova-core: gsp: decode the FIFO engine table
To: Alok Kumar <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com,
 boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com,
 apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com,
 cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com,
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com,
 linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org
References: <cover.1796191007.git.alkumar@nvidia.com>
 <9a5586440943cfea24d87f251c1990515ffc1703.1796191007.git.alkumar@nvidia.com>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <9a5586440943cfea24d87f251c1990515ffc1703.1796191007.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN0PR03CA0017.namprd03.prod.outlook.com
 (2603:10b6:208:52f::11) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|IA1PR12MB6212:EE_
X-MS-Office365-Filtering-Correlation-Id: 129f5505-2895-4153-dacb-08df52243aeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|7416014|23010399003|3023799007|4143699003|18002099003|22082099003|11063799006|56012099006|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261021135927099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: WzgCyPjFljbnHNuY6P132/Mao65TI2k3LuHkhSY/K1J4YiSAlscASjNf2YT/3c6KASo874i9iz8F2uHCTkftlOcB11hqqi0IKN9YOkn0hzRkwtDb0xrtJTevm8K0XEtokHcQsWpfjYcwvDO1SL8y/PVl4wBd99zV2wMxrl6simwxekKKzjX4XifWq3FG6GaYxUMcoXzZZCG+zxuaXFmxxSF/OkuIXgiKgkyqAypDt33UhDie8kyCfzIBOKxcrtnKZBY9p0wDvfxiaQY/3VBhV0+SSVmiyqEY9WtxrvULAusT395jm2cYAnSghTbzWHNsh+FaGnoLFQM1N8o/kGuteXJ0zZI/dEFihmJRLCA3YaQWKel/zf3Pv/DRVczRIzXccMOGJNCnzMCWj/gvSRrkhYVpuNMt/87SfwvyLAVMDnfKH9msoK5lBvyvQymutNNXkgboEC9oyCKDTyvoXigmCfk2cebjmLh1L7r8upjolEty0/mfzHBtuXnJsdDiLQto6AXY/L+gWv0kJZexw/J90I2LtleweTruv/L9+/lUHQksZ4eUhmfgdKPXl8Wr3olncKZypPJxKup20pZ3Pddh6DqjIjPIjNqB9GaVkR+J+ltYegqWFdpveKcFbOBWbPvD078mNLsg6YVARc3HFbIks1O82ycWn1GdSHLTe7KqiBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6549.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(7416014)(23010399003)(3023799007)(4143699003)(18002099003)(22082099003)(11063799006)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VU9OL2wxQzN2djYvZ1k4a3lNd3R3SmxOaFBwSEtabk12OXdSbFkvVHVQUStP?=
 =?utf-8?B?c0RrZlVETkhCK205cURMaFhCVFZqMXNhWWl1WTBZN2hOaTNGbE0vNVRONUdQ?=
 =?utf-8?B?N0xYcmF6NjAvT3NHSnpEVk9MOC9BRmNYTWh4YytxN3h1TGRYQXJmRnpRY0Jh?=
 =?utf-8?B?VXpEZmljYm4xMmJnM04vd1V1M09TSWJ0RVd4YzVLTDAxaVVLYndDY3FlYU0z?=
 =?utf-8?B?WTNuVHZEQ240b3FDSzBRbWdkcXZYZlEzQWFZcWpzZzh6b1hKRm5MUUtQYVgx?=
 =?utf-8?B?Mk0vZ3BmSFRqV3BVcFhqVUdOMWlHWUQxQ2J5TjBzYVFwQVJXd2ZUL1dOV0Ix?=
 =?utf-8?B?THJmekdSWjNYYm5qQ0o2anRXOWJqczByMDdoRmZKRlllN3hERHdBWHY2Ym1J?=
 =?utf-8?B?cUNUbXRWZjRHZzBGRzB5TEliWitsTGk3aklRaUtTMVh3eWpEcUNUOFBnZ1cx?=
 =?utf-8?B?QUgveTQ1WUpXYmxRQ3daREszSS80MUZtOHNHeFdyQnpFQnUxT0psRmdIVjZI?=
 =?utf-8?B?cWpzQlhrL05VR3VFMC9GdzRhaElhVXBqVnJBVzNZaUVlQ0J0cHlaaXhGakVX?=
 =?utf-8?B?QUdjUExPUDVKWHp6aG9LdXFZVEZSdHV0UCszcVZxQlFMbmdHRU5LbDRRUU1O?=
 =?utf-8?B?bFY3dTJnK0ZpazkzZlNEZjhnMmJTdnlNc0VtZWcwWlhCdVY4a0tVS2VqbjE0?=
 =?utf-8?B?WVJhVTQ0RDdraDROazV2SUlIdW5nRmYzQk51TXZHSHBrZjU2WTluRnhCUlo1?=
 =?utf-8?B?d1hUNFR5ZlN6OE9RQUpYMW9kcEFGcERWU3lXTktNOXNrY2FMVVNVVHYzNmtu?=
 =?utf-8?B?M2dIeVpHd2FvcDZ1dllWamJqbEZIS2hCYWRBbXhkZ2UvWndwemwwMWJLUlY3?=
 =?utf-8?B?d1hmMG1UQ1dhYXB1ZXpMMlMralV4VUZUMEw4R0wxY3VjVjlyM2xsR2NmSW9z?=
 =?utf-8?B?TmNiTVkyOXpNenhpR2xpdTVNc2J3RURPRXdTVmxRYlZDbDA1ZmJkeGtBYWNO?=
 =?utf-8?B?Wk1seFQydmViWlJCY0hrZVF2WElVMjRUbzZKQ25RWEtuNGVZRGJkVG9vV24x?=
 =?utf-8?B?bURhL2VlWHo2T0tLM2U4WG1TR2srOTJDU2Z4SkVscEhRaGFsTlN4dmwxajBW?=
 =?utf-8?B?OHpoVGplenpMV0ZMZ3cyM0Jla3lZNGU4VHZHWW41eEdqQlBMay91bEFRelNJ?=
 =?utf-8?B?TGV5a3ZUVi9aeEdnWTFzNysya1MwckdyL1hBYVRWdmdIUGxiZDBLTnd6YzJp?=
 =?utf-8?B?SlFXUzhjQXpRczFXazdpdFY3RkwrWDlsejN1MjB2VXpuaEpNMlJEaVJ3SjBQ?=
 =?utf-8?B?bkZTblR5NnUvRkxya2dSK2h0Tzg4UTVha2xCZTZPTzNYWEltY0Jvb3ozeXFF?=
 =?utf-8?B?UnVmZ2F0Uk03bEhjNE5QTWRxT0xYdlJNVDUvYW1lZ1puVFJtR0ltQ29VSWhQ?=
 =?utf-8?B?aHRTRUtZUkttbUp6eXlUZ29YQ2o1OXpaL1N2N21CYmVlRE5hbGpYQjkrV3k4?=
 =?utf-8?B?ZTV2L0p3eXZ4Y2NqUXNyaStUOFVHVXEycFRFMmRRR2s0dVdzNllHTHFnWGdD?=
 =?utf-8?B?MlpRMHc3VGZDMXVuNjZYTVJFVGJZaU5GdGtkUzRiN3VhcjRUNzIrVEhxKy8v?=
 =?utf-8?B?S2RnRDJDYU1mWThON29YTVRvcjVyQ1J5Zk1teVV2Q1lBMUIxbHJ2b2cxOXRQ?=
 =?utf-8?B?c0puUWtpUmtsOUhKMlJEU08rMDQwa1JHY3RkeW1VOHJmQ3dRTXppTlArVXAz?=
 =?utf-8?B?MXFLa2I5K1Y0cXRxbGRHaXMwVjBKL1ZJc1ZYbytzQ1N3em11bC9sQUQzVWdJ?=
 =?utf-8?B?c2xiak9PZEdmVlJyWENNcnRpaGZsQ3VlTGM3T21sK29iNHFRZkZ2ZURFRXND?=
 =?utf-8?B?dGZ5V25qTmNpYVRVRy9RWkJ1YVZXRjNqbDJ5Z0lOM0RiNVFJVHNHYnZFdXJE?=
 =?utf-8?B?YjRubXJxZTNKZXNEaUhRdFNKMWJqZDJINUQ3TmpWRWVsYU9Ra1NXRXV1Q255?=
 =?utf-8?B?WU9ITjlZRWRRcjRIWXBQditWVm9Hc0MzS3ZhRExzZEJzRTlWcStzNnNxbkVO?=
 =?utf-8?B?MlBVc0pFcXRaTThCMEpjV1paMkNLbzJJUU1RU01FSmRENWNseHB5UFdkeGtu?=
 =?utf-8?B?aG5jWmFuWjRLMUtHMWhnTU1jOGVjc0tzenZNaUxlNEZRTEc3V3hWQUtHMFZR?=
 =?utf-8?B?ZXJvNjhTbXQ1KysrOXZhbGR6eHVocjN3OEozOFprMmJKNU9NYlJiZzI2bDhz?=
 =?utf-8?B?QmkyNTQ3ajlOcUd5N1F2QzFUNnFQdTUrMzhNOVJ5ZmRvblUybmdXSWJrekQ1?=
 =?utf-8?B?RFJRaEZWOE8zL1FCOWtxN21oKzYwbnBLd1l3NGRPNmQyYmhsQll5dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 129f5505-2895-4153-dacb-08df52243aeb
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:32:47.2934 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZiEMzZDcdJozL+lpwmJMife6XmPGCSHH/5i67V4yjh30LS9gcdR7fykcvxxPs2j2Jefr45/iYvaFHgsbf64StA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6212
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 3:28 AM, Alok Kumar wrote:
[...]
>  // Decode:
>  
> +const MAX_FIFO_ENGINES: usize = 256;
> +
> +/// Bit mask for `NVGMC_SC_ENGINE_FLAGS_IS_HOST_DRIVEN`.
> +const ENGINE_FLAGS_IS_HOST_DRIVEN: u32 = 1 << 0;
> +
> +/// Host-driven GMC engine IDs in hardware FIFO order, including any repeated IDs.
> +///
> +/// # Invariants
> +///
> +/// `count` is at most [`MAX_FIFO_ENGINES`]. The first `count` slots are the retained engine IDs.
> +#[derive(Copy, Clone)]
> +pub(crate) struct FifoEngineList {
> +    gmc_ids: [u32; MAX_FIFO_ENGINES],
> +    count: usize,
> +}

with MAX_FIFO_ENGINES increased to 256, and FifoEngineList implemented with Copy, it could overflow the stack,
could we consider moving this to heap, similar to what's done in openRM?

something like this:

--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -331,19 +331,21 @@
 /// Host-driven GMC engine IDs in hardware FIFO order, including any repeated IDs.
 ///
-/// # Invariants
-///
-/// `count` is at most [`MAX_FIFO_ENGINES`]. The first `count` slots are the retained engine IDs.
-#[derive(Copy, Clone)]
+/// The IDs are kept on the heap, so that the list can be moved without copying them.
 pub(crate) struct FifoEngineList {
-    gmc_ids: [u32; MAX_FIFO_ENGINES],
-    count: usize,
+    gmc_ids: KVec<u32>,
 }

 impl FifoEngineList {
     pub(crate) fn gmc_ids(&self) -> &[u32] {
-        // PANIC: The type invariant bounds `count` by the array capacity.
-        &self.gmc_ids[..self.count]
+        &self.gmc_ids
+    }
+
+    /// Returns a copy of the list.
+    pub(crate) fn try_clone(&self) -> Result<Self> {
+        let mut gmc_ids = KVec::with_capacity(self.gmc_ids.len(), GFP_KERNEL)?;
+        gmc_ids.extend_from_slice(&self.gmc_ids, GFP_KERNEL)?;
+        Ok(Self { gmc_ids })
     }
 }
@@ -450,12 +452,8 @@
     /// Returns the host-driven engines in their firmware FIFO order.
-    pub(crate) fn fifo_engine_list(&self) -> FifoEngineList {
-        // INVARIANT: The list starts empty and appends at most one ID per supported input slot.
-        let mut fifo_engine_list = FifoEngineList {
-            gmc_ids: [0; MAX_FIFO_ENGINES],
-            count: 0,
-        };
+    pub(crate) fn fifo_engine_list(&self) -> Result<FifoEngineList> {
+        let mut gmc_ids = KVec::new();
         for (&gmc_id, &flags) in self
             .fifo_engine_gmc_ids
             .iter()
@@ -463,13 +461,10 @@
             if flags & ENGINE_FLAGS_IS_HOST_DRIVEN != 0 {
-                // PANIC: At most one slot is filled per input, and the input has at most
-                // MAX_FIFO_ENGINES entries, so the next retained ID always fits.
-                fifo_engine_list.gmc_ids[fifo_engine_list.count] = gmc_id;
-                fifo_engine_list.count += 1;
+                gmc_ids.push(gmc_id, GFP_KERNEL)?;
             }
         }
-        fifo_engine_list
+        Ok(FifoEngineList { gmc_ids })
     }

--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -70,8 +70,8 @@
     /// Returns the host-driven engines in their firmware FIFO order.
-    pub(crate) fn fifo_engine_list(&self) -> FifoEngineList {
-        self.fifo_engine_list
+    pub(crate) fn fifo_engine_list(&self) -> &FifoEngineList {
+        &self.fifo_engine_list
     }

--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -172,7 +172,7 @@
-            fifo_engine_list: reply.fifo_engine_list(),
+            fifo_engine_list: reply.fifo_engine_list()?,

--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -164,10 +164,10 @@
-    ) -> impl PinInit<Self> + use<'gpu> {
-        let fifo_engine_list = info.fifo_engine_list();
+    ) -> Result<impl PinInit<Self> + use<'gpu>> {
+        let fifo_engine_list = info.fifo_engine_list().try_clone()?;
         let vmmu_segment_size = info.vmmu_segment_size;
-        pin_init!(Self {
+        Ok(pin_init!(Self {
@@ -180,7 +180,7 @@
                 fifo_engine_list,
             }),
-        })
+        }))

--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -634,7 +634,7 @@
                             &gsp_resources.boot_result.static_info,
                             TOTAL_CHANNELS,
-                        ),
+                        )?,
                         GFP_KERNEL,
                                      
