Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1919606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJIzvDSQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87138112358;
	Tue, 15 Dec 2026 22:21:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B11B10E10B;
 Tue, 15 Dec 2026 22:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797373298; x=1828909298;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=be2YRFcd4doKmPUW75R1TGhTZhkbIhcfoMjVE2qz9Ko=;
 b=RJIzvDSQPHcRm1ZdIGh5+6vNIvx8kmd0RdfSNBEeGB3MzKjjrRUyynSy
 xHtnvSmwr42wCf7mxgVAJ7Ptim2I4m+cTMcnCU6vGUnd1ev3a1JNt9Yo+
 svF7VbmfgpLvBGIK1Al8I2j+JZH9WuvbINAo3bNq0nnUxRayNWrmxTwHu
 pN8Mz9AWYWjiV1c2WAnXPL3PMTHfMqIx5/iwDDFcaIEWLwHFSk4EEpE1w
 GTvjjkiUBi4pFkwt0DoKQZIaGobHG3kFkfRoIsftagsTDt5mvfUWCZrVT
 Kw+4nspc1AQ+tLE59ReUgQIrQe5AdodiLFANvAuJP1diLvq5B5YOZt548 A==;
X-CSE-ConnectionGUID: ZvPTwGihQjCtJ3H0+6m1Gw==
X-CSE-MsgGUID: RKm90cRPSF6yZ7zO5PaPyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1211644"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1211644"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:21:37 -0800
X-CSE-ConnectionGUID: 2gFwkytVRkWeqc8oYTe8Ow==
X-CSE-MsgGUID: hugz5wSBRLybM83MnS6eHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8681253"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:21:35 -0800
Date: Wed, 16 Dec 2026 00:21:30 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Jerleke - NaDox <andre@nadox.se>
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com,
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net,
 airlied@gmail.com, simona@ffwll.ch, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
Message-ID: <ayG9arV1OfGdru4j@intel.com>
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
 <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:36:54PM +0100, André Jerleke - NaDox wrote:
> On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrjälä wrote:
> > We're not going to add these kind of fastset hacks back. They are
> > basically unmaintainable. The correct solution would be to actually
> > implement proper SSC support.
> 
> Hi Ville,
> 
> Thanks for looking at it. Understood, no more fastset special cases.
> 
> I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
> set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
> set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
> computes is the same as what the GOP programs.
> 
> Which signal should decide when to enable it? On this laptop the GOP
> enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
> (what intel_cx0pll_update_ssc() checks) is false. The panel sets
> DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
> dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
> the DPCD bit, or both?

For eDP is should be based on the combination of VBT block 40
ssc_bits (we should rename that to ssc_enable) and the DPCD
caps. The VBT block 2 ssc stuff is apparently only meant for
external DP, which I think we can ignore for now.

-- 
Ville Syrjälä
Intel
