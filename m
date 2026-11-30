Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E37606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=STReibmw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 386C110E051;
	Mon, 30 Nov 2026 12:53:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AD7210E051;
 Mon, 30 Nov 2026 12:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796043202; x=1827579202;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=kEliRDD/YL5mGOsluxIzsLDNv2BYkaFG83lOh3zV2Qc=;
 b=STReibmwkdlZTeEIrpO6KNKIiMsqVKc7bHXK3qGi7vsIkjkHN1fmZigT
 mppnbspuZfFzeLKOwX7Hg7OOCbPA0ehPtErSJnDcA0MxA37pixUwoKm98
 imvDx23GCEwOIlv5u2aMPCsXi7985/cLqmGeR1L7F+H2hPy1xucTDhFl8
 gI9JiTkAm+zpLQR5Oxfw7VjiNUJ1XcJ+iqmeCbetTFx+XbgEtsbLLvhGL
 Mg/pqdG3p2Rk2BxikuawJGPUAymum8OALEJIX2TFwFqeHv5Qj+A/IPhZ3
 MJod2kFKvpfrLv9paIHSEGUGCAiycaABNTXjyjOQyXdu+RnpwSoTrU7q1 A==;
X-CSE-ConnectionGUID: jzLSTAjcQ5Cxd4mFCUXqGg==
X-CSE-MsgGUID: tRWU+fK0Qrmf2oO5uemCNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4770575"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4770575"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:53:22 -0800
X-CSE-ConnectionGUID: p3k1MMsdSGi7p88nHXstrw==
X-CSE-MsgGUID: kalRYpFQT8+un1UvrkswAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12709651"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:53:20 -0800
Date: Mon, 30 Nov 2026 13:53:15 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Matthew Auld <matthew.auld@intel.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>
Subject: Re: [PATCH v1 1/1] drm/ttm/tests: s/recrusive/recursive/
Message-ID: <7mgbopbnw2csjzsjaym4oiq7hxrbloyerb6x3apm4tp4pfaql6@xpttswymsija>
References: <20261126164516.102435-1-michal.grzelak@linux.intel.com>
 <20261126164516.102435-2-michal.grzelak@linux.intel.com>
 <d22a6663-4b0a-49a2-aa54-4008c64f4ce0@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d22a6663-4b0a-49a2-aa54-4008c64f4ce0@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:14:34AM GMT, Matthew Auld wrote:
> On 26/11/2026 16:45, Michał Grzelak wrote:
> > Remove typo from KUnit test case.
> > 
> > Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
> 
> Reviewed-by: Matthew Auld <matthew.auld@intel.com>

Thanks Matthew for your review. Could you push this? I don't have commit
right for drm-misc-next. 

BR,
Michał

> 
> > ---
> >   drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
> > index e22a1335f1664..88902e15cb273 100644
> > --- a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
> > +++ b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
> > @@ -1117,7 +1117,7 @@ static void ttm_bo_validate_evict_gutting(struct kunit *test)
> >   	ttm_mock_manager_fini(priv->ttm_dev, mem_type);
> >   }
> > -static void ttm_bo_validate_recrusive_evict(struct kunit *test)
> > +static void ttm_bo_validate_recursive_evict(struct kunit *test)
> >   {
> >   	u32 mem_type = TTM_PL_TT, mem_type_evict = TTM_PL_MOCK2;
> >   	struct ttm_operation_ctx ctx_init = { }, ctx_val  = { };
> > @@ -1200,7 +1200,7 @@ static struct kunit_case ttm_bo_validate_test_cases[] = {
> >   	KUNIT_CASE(ttm_bo_validate_deleted_evict),
> >   	KUNIT_CASE(ttm_bo_validate_busy_domain_evict),
> >   	KUNIT_CASE(ttm_bo_validate_evict_gutting),
> > -	KUNIT_CASE(ttm_bo_validate_recrusive_evict),
> > +	KUNIT_CASE(ttm_bo_validate_recursive_evict),
> >   	{}
> >   };
> 
