Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3766D606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDbRavBM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CC8210F659;
	Tue, 29 Dec 2026 14:54:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A802C10F650;
 Tue, 29 Dec 2026 14:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556048; x=1830092048;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=IJyoUMSjXjqrLZX/4feb+IQZ1ggMFssDRa0KIQdJ6Sc=;
 b=nDbRavBM2/CO9YQ99YqoZ7Tfb0+xBLx2ZLATEr4cmxzoFmHQjkF6nidg
 qsE19HABpvx01hJFFyn0LscKdauHUI3FFjl8r623whprSlKmNS1yO91Zf
 fDBIL/1IPAJi3PrtofDfqg/J/urgb1iPlcEx0kOYCupEYbH6mJceBYiDn
 GphiCaAvs4LKW7gPgYGbEGf2uWFBqovFIoCnjbP1DkxCDAimnxE5sQnW3
 4mUHo9K3Ggy4ssGTm5nZSYXK2WLlccQkHkhbGvEib9bgAEB7zScs0Q/OF
 dC9m9fQEyLUxl0MxkZKQ+8iCjX3guspdqtWpcm70PRgIJAefYjVOJwzZC A==;
X-CSE-ConnectionGUID: mgBhEPTmSgK+BzCRuEyXlQ==
X-CSE-MsgGUID: aKY0mKG/R7qjp2La1JudGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359278"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359278"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:07 -0800
X-CSE-ConnectionGUID: 6bWWrkPER5CiFWz2lEO0Gg==
X-CSE-MsgGUID: PYTMz0JsRimk7LXT2b0uOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528397"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:54:06 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:18:02 +0530
Subject: [PATCH v10 04/19] drm/i915/display: Add HAS_DP_SYMBOL_TG()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-4-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 chaitanya.kumar.borah@intel.com, uma.shankar@intel.com, 
 suraj.kandpal@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a macro for the display versions with the DP link layer (LL) symbol
based timing generator.

Bspec: 68849, 69961
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_device.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
index 769a634f5a7e46d6f8485ac3247e2c3138705910..a57494ce41cf58613c4ad135cfc22cbf22d6b63c 100644
--- a/drivers/gpu/drm/i915/display/intel_display_device.h
+++ b/drivers/gpu/drm/i915/display/intel_display_device.h
@@ -169,6 +169,7 @@ struct intel_display_platforms {
 #define HAS_DP20(__display)		((__display)->platform.dg2 || DISPLAY_VER(__display) >= 14)
 #define HAS_DPT(__display)		(DISPLAY_VER(__display) >= 13)
 #define HAS_DP_MST(__display)		(DISPLAY_INFO(__display)->has_dp_mst)
+#define HAS_DP_SYMBOL_TG(__display)	(DISPLAY_VER(__display) >= 35)
 #define HAS_DSB(__display)		(DISPLAY_INFO(__display)->has_dsb)
 #define HAS_DSC(__display)		(DISPLAY_RUNTIME_INFO(__display)->has_dsc)
 #define HAS_DSC_3ENGINES(__display)	(DISPLAY_VERx100(__display) == 1401 && HAS_DSC(__display))

-- 
2.25.1

