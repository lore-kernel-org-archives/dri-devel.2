Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86995606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PVeiKlnn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E862911249D;
	Wed,  2 Dec 2026 19:54:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C893B112499;
 Wed,  2 Dec 2026 19:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796241238; x=1827777238;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=3wM4daGZROKqc04LIwyZCh8YE33rSW0o/BQhTwj8VM8=;
 b=PVeiKlnnUatJc4O5hLho92XLCeNoo5pTDVUg3bHXMolsaZAJST6JqkIA
 9MxSiXDDrxwzupqlCXMkP1oBWSsEnnL1d86gchsdH1zifQTVNsxCQGJhV
 FS3QUVWTtDWh/LA5HqDKYW6YwtCVHkv46zWC/CcGj3faBZEJmp1LbncUV
 Z5APmnMjaG3BflKHVRtRNxu5wtYDQejEfUp6sI9JbiTgJRhMQNyWpEuxb
 q+JTiutMHfjhQWY1tHI0fSIheDV0RyXAmL6u4N4ladE+9/4mq1YPt9qO7
 B7yVIbKauRIczdVG5PYR2apxMXiqnOevgo5usRIUv1q8OJOpfCPA1VxUi g==;
X-CSE-ConnectionGUID: ABIQyMOwT7ilTQDeYp/fGw==
X-CSE-MsgGUID: 7RQDsFYRQw28eF4hklE8vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5086007"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5086007"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:27:04 -0800
X-CSE-ConnectionGUID: e6shN2haSTCywb562vqIRQ==
X-CSE-MsgGUID: WYOqkNu6TrKQUipn2LUaHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13805236"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:27:03 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:27:02 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:27:02 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:27:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LRXmPLCva9D+1PHorKPR+xvFlSt5aJh+dN6m8n9L1oWsjfYQ2MKoA7bbjF/FWx6uJk+7rvfGbPHgRwkF03/EBIrj+4jQYuZmWgDzvSFX9ZUvQrBZBDhEFtpdbyISmGrRnQ5gMxI/DvhS7HP04fZehj1/NSDYH10DBU6pYVSP4dbX85wcONQMKOsOtG7M4OJdFREjudh1zTp62D2p8kcDaEw3alp3Mcnk7DY6dpOzVoJLcfXnjZ0bBiUTxhKvvL/mnXdkCIpx95N+Qu4QqXjoygGHSwarG3UBC6ZrUnqoXW4QYe50q71YpBlH92MeK8iJ0eU+qUcdwZzXpVHXf9tOrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fdopMzpkn9bE/HtCZGmG9IFxBt5jLbAQiapvrbTiEP8=;
 b=hMg98MYmmOuZa/gQtoClXZU4Vj3A3MIvsoACtJp2VzcGQT7M+QOf+feNdN/Gn23tQLb+1PH4gwZybqx3H0skQ7g6zCXZ+4YvA+PeHbUiYuarh1c2M26uzSRpvDDA8a+TUAiM+NhesbSYOXOaFXY5kECdarZhIWVHvK2EUUtO40wWpyarvMqw35/xj3DNsJef6P4a3BF8McpjFPfP0yMSJ/o6DEwVo6k4h9vXKW37D2Z8Eq/RZjkxHt6lII1pvJwxE5P2Lu+QZLZz1dYLDmmxmqHRrHwVi2N5JZGXPFTqxuYKHbV7ULiu0CLM/kgHR/kHKPlBWgU7MVxVx272LQdaHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MN6PR11MB8243.namprd11.prod.outlook.com (2603:10b6:208:46e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:26:53 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:26:53 +0000
Date: Wed, 2 Dec 2026 11:26:51 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 07/33] drm/ttm: Harvest beneficial-order pages on
 defragmentation moves
Message-ID: <axBw+z9odq2y7y6r@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-8-matthew.brost@intel.com>
 <sashiko-outbox-244506@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244506@kernel.org>
X-ClientProxiedBy: PH0PR07CA0099.namprd07.prod.outlook.com
 (2603:10b6:510:4::14) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MN6PR11MB8243:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a749e1a-6ba7-4858-606f-08df50aa38b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: eYWtz+dwb/yYIao0T0+tzea17+ysJVyVI7T0f/MEi333COHPuRjCo1QwheH8EiZdReBveqfpBOgxo916tYmq/K8rudh8T7+YqgvuX2zhBQyFD0gqiMs8vqRLID1WhQz2hAL6Z1ATTHd0V7Wl3qgdKNDebvn+43EDjdKzJbrlNaXtQlvjz8UY0QgnbQ0iXq76fTI/0G0Blr9XGPKmYFlqrDFvDcl7R6uRreh6gD69Dvpas5ETVjLTJzedsWHcrwH+d787pMMqKTag30kOy0+8d6GEDKMK2ezB08/pwfDbWAFr5iNGLhQ888pHju5Z9MQ5bpDe/GoQQew5hJsLadE14H/5BUxQuxvJ8GkXNcJGiPsTnrd5Ck+aS12BHYB0cNP989jrAstTNwVBJK8yOoWsxgbDiPuP1Rqj+EtrGWapiRNKnn4vTm/USUwJl9VijbZT/wiLXNVK6NkMXnomhoX9DdNSswn5n5WDTBbYR6FZ2FlBagvCbY2/SAZab2irQ8EOtFvu8MNq+ojBgwD6LGvcELKeLBe8OgmQXeK9bfIjwK/iyBBmysJhLZRILH5qXpklfQb/K242U7QD++qR18/mM+B9bUk9xgJ7X3MjdloLyA0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?VDFyNcqsQbu3ra8b89yTG5I1Ypv0o8WjJUDPbKlO9XyU16MB+E/B4lHhS9?=
 =?iso-8859-1?Q?RR3gC9DuwD/mEdW8suGap9uOm242l6qpM+ltf69ZylF/S/u9EfcgNu+FF3?=
 =?iso-8859-1?Q?pnj4wibKIJeFGk8OtyHwCYy86QqMRV9qydRiYhMw+KoCamgszlo5uiEerW?=
 =?iso-8859-1?Q?di0UeUbwo48q1xjufQIdhfgwzHNIxfxqDUiCt3j3Vff+SH0YIE0Wbycikq?=
 =?iso-8859-1?Q?tuHr5iCORX4Ly67z3s/J9hgSeuVPRpCw/Bgz6uIkTMddaZP1kKXV0GQA2A?=
 =?iso-8859-1?Q?vJbi8v8HtPAqwB1ulpf1FoV30i72Wn+qbaC+JlmiJzElQnHSXWaMQ5aedJ?=
 =?iso-8859-1?Q?FpAcRQjn3v7z07/geiihXM/V9TG1RIMZN55jukWVebUF1Lsa+oJ5sQYCQ9?=
 =?iso-8859-1?Q?0XuwsWvDeZY3pqJyNZZWCQTzLv+9uIYGjrr6eFpUGptoqq/4+Y2p0Zj1Ka?=
 =?iso-8859-1?Q?51fQb0IGZayJawP86w41caqzkASMUxW3SgzvybUB2q0op4nAWIc+/ppQVF?=
 =?iso-8859-1?Q?WtAaSZawLru667sYBk+z0tOEhXInZHT6sm1jN2eIGjYU8LCgBRb5pwjjkv?=
 =?iso-8859-1?Q?T62UVqZgju7Lm+TFZSIukfSYGCrfDEQ/0HzWjPVB2RUch+B6oogXHv3yGk?=
 =?iso-8859-1?Q?PXmlhDzNaKQKzVeLRylGoqPd6DVK6TC9mhhO92xW8uUeji+8n4D4JwSr02?=
 =?iso-8859-1?Q?v5Lp003+xGAVjPGvUVXS9KaE8ke8lLEQNW542QQpije7xpDFYSvmz9AteN?=
 =?iso-8859-1?Q?FUP8GRcgWtlsXItCpDcGZ+xi99csQqYkpmDzyOrgAxozkzvLz4XmPvM8Sy?=
 =?iso-8859-1?Q?/mVPvKK91Ats5+9WjB/OfdL4dKZV8mTPB2lZb16fRrhouexYWyHipUbrZq?=
 =?iso-8859-1?Q?A+IaFxkb+Tj/0JjjsluKvdKOrfdYVc14KmPy1U7hSQfLqgCHApFEEuoVkp?=
 =?iso-8859-1?Q?GgfvqBcefWEs7VwTvtlCRidU4CWNCc79UIq/x9E9Cq60AUT0nx7aMWNQxR?=
 =?iso-8859-1?Q?OtcfmujpwqwxrZu3HFs2dHBNRBmG/c7/QLaLO/W4qf7jBlzliDR1nOBRme?=
 =?iso-8859-1?Q?9ao0kZVUSrsDDWMd9p+lckHgyUefkLrA4OtywCiM1ARQ7vjShQ1w4/cA7Q?=
 =?iso-8859-1?Q?uMQmyyt7+IRHPN7JSH8UXbc15ZVr0GjWi7z9KOGL0sqES85qhgCFdV90Pn?=
 =?iso-8859-1?Q?oyC2UBoD7dDhe6LzL0yt6gJXtOiy6JD2MtzXJNdsd/Lh5iNisoyw5yCcSY?=
 =?iso-8859-1?Q?giJEmHEGZYanZumHZjFCLt08o0B3euVCNvYuVBR0PLCj7h9V0jyFB84yrH?=
 =?iso-8859-1?Q?N88jSyhrQw4HNxvqhUH+IA8yUnlnJAMVucUuRNHpZqMp4umJ7rIemNceDK?=
 =?iso-8859-1?Q?GPaGZpRVZ70lb6i/eOnRZB4Klkd9MHUjIDUNjkdv53fuqSj3KxYCD+q5iN?=
 =?iso-8859-1?Q?cabPVzxRKrhk5OURSa7l9MsSHhh4hgvvjxo2w1TCwjvki1d48fD5FLL0iB?=
 =?iso-8859-1?Q?5TGi+cEaofQghflXDw4T4ebaVitIidtnNnkquYzJx2i6oMtk/YSMWUqyv/?=
 =?iso-8859-1?Q?qftPNySBim7VQMzLC1LNyt/SlKrsRp8QHnUSdSl/MUGDUim7JULUgljwJB?=
 =?iso-8859-1?Q?FzafxXjE1WlrmE5w2fsJf3z8KinlAVNv4A0dQFfd2ijiQyF5TbSp8MFZap?=
 =?iso-8859-1?Q?DHVJVGHvEDnxK2DWOetCEpmoXIFiC/hju/7TNZK4ODp+XNyhFgPW2HW8c+?=
 =?iso-8859-1?Q?F74B1EcdhCAROeX3YIPkkh7QFxyZtofHIw17sc5OgiryLq+JDREXeSy3q+?=
 =?iso-8859-1?Q?YMMh5Uzfgg=3D=3D?=
X-Exchange-RoutingPolicyChecked: ixxNoaRV5uAzfG7OBTQkojbC+WPtgdAxQy+NW2YXjIBgKtev7JJUxxithxAVfRzKd0aVITr/PLr1tdWkLNtiABg/Xgu9Iaf9guGM9jnR19DjoPWVHjYoNvkzoXM5fSfQBwV75Rq5MH2G/1FgMXR3JwwmrD4Ib+tta471cSTTFH67qzemDKsWSYO1l8wgyjYMikmeYZvzqb82TgKuJTZytGWSTPEam6N0wwUqf4znDhuiEsm45ob/kGzh3DMGerCuweHhhGlK6fvBuf/b9z6D+XeaapyIx4Vs6+GwroOEN02M0npOe0nBq0qeEuX8jHt8rkpfcXh6NzQsOaqOfbJvwg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a749e1a-6ba7-4858-606f-08df50aa38b6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:26:53.7879 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: csyLqjk/0cEAa6vtQZxyXXDydORx6kuAaFJGUj1DD5ndCgVlxL1KPYVZ/OnLql+rxrtVw4NwGfX1fvp+INMx8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8243
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:27:32AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/ttm: tail-page harvesting on unaligned chunks in
>   __ttm_pool_alloc()
> - [Low] drm/ttm: missing kernel-doc member descriptions in struct
>   ttm_pool_alloc_iter
> --
> 
> commit b5d32192ac0036b39c488e2913939a83996181d5
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/ttm: Harvest beneficial-order pages on defragmentation moves
> 
> This commit reuses already beneficial-order chunks from the old tt during
> defragmentation moves and harvests the remaining old pages if allocation
> falls back below the beneficial order after making partial progress.
> 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index a117bd9089af6..111d83da5971b 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > @@ -808,6 +808,149 @@ static unsigned int ttm_pool_alloc_find_order(unsigned int highest,
> [ ... ]
> > +static unsigned int ttm_pool_defrag_old_order(struct ttm_pool *pool,
> > +					      struct ttm_tt *old_tt,
> > +					      pgoff_t off, pgoff_t *cursor)
> > +{
> > +	struct page *p;
> > +
> > +	while (*cursor < off) {
> > +		p = old_tt->pages[*cursor];
> > +		if (!p || ttm_backup_page_ptr_is_handle(p))
> > +			return 0;
> > +		*cursor += 1UL << ttm_pool_page_order(pool, p);
> > +	}
> > +
> > +	if (*cursor != off)
> > +		return 0;
> > +
> > +	p = old_tt->pages[off];
> > +	if (!p || ttm_backup_page_ptr_is_handle(p))
> > +		return 0;
> > +
> > +	return ttm_pool_page_order(pool, p);
> > +}
> [ ... ]
> > +static int ttm_pool_harvest_remaining(struct ttm_pool *pool,
> > +				      struct ttm_tt *old_tt, pgoff_t off,
> > +				      struct ttm_pool_alloc_state *alloc)
> > +{
> > +	/*
> > +	 * @off is always an old-tt chunk head here, never a tail page, so
> > +	 * reading the per-chunk order below is safe. This holds because:
> > +	 *  - Old chunks are self-aligned: greedy largest-power-of-two fill
> > +	 *    places an order-k chunk at a 2^k-aligned offset, so any
> > +	 *    beneficial-order-aligned offset is a chunk boundary.
> > +	 *  - Fresh defrag allocations are capped at the beneficial order (see
> > +	 *    ttm_pool_iter_acquire_page()), so they advance @off in beneficial
> > +	 *    steps and never overshoot into the middle of a larger old chunk;
> > +	 *    super-beneficial old chunks are always harvested whole by
> > +	 *    ttm_pool_iter_reuse_old().
> > +	 *  - We are only reached once the defrag budget/prealloc is exhausted,
> > +	 *    which in the capped/prealloc config leaves @off beneficial-aligned
> > +	 *    (or, in the sub-beneficial tail, already walking old boundaries).
> > +	 */
> > +	while (alloc->remaining_pages) {
> > +		struct page *p = old_tt->pages[off];
> > +		unsigned int order = ttm_backup_page_ptr_is_handle(p) ? 0 :
> > +			ttm_pool_page_order(pool, p);
> > +		pgoff_t nr = 1UL << order;
> > +		int r;
> > +
> > +		r = ttm_pool_harvest_page(old_tt, order, off, alloc);
> > +		if (r)
> > +			return r;
> > +
> > +		off += nr;
> > +	}
> > +
> > +	return 0;
> > +}
> 
> [Severity: High]
> Can ttm_pool_harvest_remaining() and ttm_pool_iter_reuse_old() harvest tail
> subpages of a multi-order chunk in old_tt as order-0 pages when old_tt has
> unaligned chunks?
> 
> If ttm_pool_restore_and_alloc() falls back below beneficial_order (setting
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED, e.g. allocating order 8 at off = 0..255)
> and is interrupted (-EINTR in ttm_pool_restore_commit()), resuming it
> re-enters __ttm_pool_alloc() at off = 256 and resets it.order from
> ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc) based only on
> alloc->remaining_pages, which can place an order-9 (512-page) chunk at
> unaligned offset 256..767.  In addition, __ttm_pool_alloc() starts defrag
> allocations at MAX_PAGE_ORDER rather than capping at beneficial_order.
> 
> When that tt is later defragmented and new_tt allocates a fresh order-9
> chunk at off = 0..511, off = 512 lands on a tail page inside old_tt's
> chunk at 256..767:
> - In ttm_pool_harvest_remaining(), ttm_pool_page_order(pool, p) reads
>   p->private == 0 on the tail page (or dereferences NULL on dma_alloc
>   pools) and harvests pages 512..767 as order-0 pages.
> - In a sub-beneficial tail where it->order < it->beneficial_order (e.g. a
>   768-page BO), ttm_pool_defrag_old_order() sees *cursor != off and returns
>   0, which ttm_pool_iter_reuse_old() treats as a valid order-0 chunk head.
> 
> When the move commits, ttm_tt_defrag_disown_borrowed(old_tt, new_tt)
> strides by new_tt's chunk orders (0 -> 512) and clears old_tt->pages[512..767]
> while leaving the order-9 head at old_tt->pages[256] intact.  Unpopulating
> old_tt then frees pages 256..767 as an order-9 allocation while new_tt
> still uses pages 512..767 (use-after-free), and unpopulating new_tt later
> double frees those tail pages as order-0 pages.  On the failure unwind path,
> ttm_tt_defrag_disown_borrowed(new_tt, old_tt) strides by old_tt's chunk
> orders (0 -> 256 -> 768), sees new_tt->pages[256] != old_tt->pages[256], and
> skips clearing new_tt->pages[512..767], freeing tail pages still owned by
> old_tt.
> 

This looks real. TTM/Xe assumes that each page index is order-aligned.

The __ttm_pool_alloc algorithm enforces this, and preallocation,
defragmentation, and harvesting all follow the same paradigm.

An interrupted restore can break this assumption. My plan is to reduce
the maximum order during restore based on the starting offset (for
example, a restore beginning at index 256 would have a maximum order of
8), so that restores continue to follow the existing index/order
alignment paradigm.

Matt

> > @@ -821,6 +964,7 @@ struct ttm_pool_alloc_iter {
> >  	struct ttm_tt *tt;
> >  	const struct ttm_operation_ctx *ctx;
> >  	struct ttm_pool_alloc_state *alloc;
> > +	struct ttm_tt *defrag_old_tt;
> >  	unsigned int beneficial_order;
> >  	gfp_t gfp_flags;
> >  
> > @@ -829,9 +973,50 @@ struct ttm_pool_alloc_iter {
> >  	enum ttm_caching page_caching;
> >  	bool allow_pools;
> >  	bool fail_beneficial;
> > +	unsigned int alloc_count;
> > +	pgoff_t old_cursor;
> >  	struct page *p;
> >  };
> 
> [Severity: Low]
> struct ttm_pool_alloc_iter has a kernel-doc comment block above it, so
> adding defrag_old_tt, alloc_count, and old_cursor without @member
> descriptions triggers scripts/kernel-doc warnings under W=1.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=7
