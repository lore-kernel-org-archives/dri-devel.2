Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7F2606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q4y6fbSv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C6EC10FACB;
	Tue, 22 Dec 2026 13:11:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E85510FACB;
 Tue, 22 Dec 2026 13:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945096; x=1829481096;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=pEwcHtp8w9HDqQrCkt7jQfj8SwfYByD46umgbpLANCA=;
 b=Q4y6fbSvehCU7vxLnRE6iRAOYZFD7r3O+oCBATQQfeEiLYFCFABwLyjy
 KyIPHrjOnfV911R53UBpN6a4NxYPZpsTXwGtjsFZe5OzX+5Z8vwIjqhac
 nMzW1LZWq4kJUXjXlnajW5DSHn7feaE7VxlqZBWgPYBmeiMwQVGK2TWd8
 cnaM+3SemalzaClqV8xpTKk9oZidXAOOYktm+pmimfc83tI++UrqNs3VS
 Ol3qPP2YQ042v3PylOtFO5Xf85Unk02k8+i9OFoahUgED3y7KAVKBHINW
 RbhYvtZrt0LyTDw2r9v2b8sDXsk9mVM67fLPXC53tW3hAc0jNgZetwx92 Q==;
X-CSE-ConnectionGUID: ZBaLbeNfRxKxXmjZ9jP5jQ==
X-CSE-MsgGUID: 4kZ+mnCLS82ZEQk/z3PVHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7058802"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7058802"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:11:35 -0800
X-CSE-ConnectionGUID: 7Fv3Aup1Rj62OTgvGY2dpg==
X-CSE-MsgGUID: grgljK6EQRuUTJlERjEvMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="10612924"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.243])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:11:34 -0800
Date: Tue, 22 Dec 2026 15:11:30 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Yitian Shao <fighters390@qq.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v8 0/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
Message-ID: <ayp3At4gc1TbIrTW@intel.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 06:48:04PM +0800, Yitian Shao wrote:
> This series makes HDR work on pre-ICL eDP panels that decode the metadata
> through the Intel AUX HDR interface instead of a gamut metadata DIP.
> 
> Patch 1 removes the LSPCON check from intel_dp_has_gamut_metadata_dip(),
> which made the helper answer the wrong question.
> 
> Patch 2 attaches HDR_OUTPUT_METADATA on eDP when the panel's TCON advertises
> PQ decoding, and skips the infoframe when no DIP is available.
> 
> Patch 3 refuses HDR support on an LSPCON whose port cannot transmit the
> gamut metadata DIP.
> 
> Patch 4 writes the content luminance unconditionally.
> 
> Patch 5 makes a metadata change force a full modeset on connectors that use
> the AUX HDR interface, instead of relying on mode_changed, which
> intel_crtc_check_fastset() clears again for a metadata-only change. This is
> the fastset issue Ville described: the AUX HDR interface also sets up the PQ
> decode and the segmented backlight, so the TCON has to be reprogrammed even
> when nothing else in the mode changes.
> 
> v8:
>  - Address the Fi.CI.CHECKPATCH findings:
>    * patch 1: rewrap the commit message line that exceeded 75 columns.
>    * patch 2: fix the continuation line alignment of
>      intel_dp_hdr_metadata_supported().
>    * patch 5: split the over-long privacy_screen_sw_state condition line.
>    No functional change.
> 
> v7:
>  - Fix the threading: the patches now reply to this cover letter. The
>    previous version was sent through a mail provider that rewrites the
>    Message-ID header, so the In-Reply-To of the patches pointed at an ID
>    that did not exist as delivered. The patches are now sent in a second
>    pass with an explicit --in-reply-to pointing at the delivered cover
>    letter.
>  - Patch 2: require the backlight to be present in
>    intel_dp_aux_is_hdr_backlight(), so the HDR metadata property is not
>    attached when intel_backlight_enable() would bail out and leave the TCON
>    unprogrammed. Reported by Sashiko. The Reviewed-by is kept since this
>    only adds a guard; Ville, please drop it if you would rather re-check.
>  - Patch 4: add the Fixes tag for b0944c983d27. Suggested by Sashiko.
>  - Patch 5: add the Fixes tag for 82ab75c4520c. Suggested by Sashiko.
> 
> v6:
>  - Rebased onto current drm-intel-next. Fi.CI could not apply v5: patch 2
>    still expected the old include block in intel_dp.c, and patch 3 the
>    drm_dp_dpcd_read() based intel_lspcon_detect_hdr_capability(). Only the
>    context changed, the patches themselves are identical to v5.
> 
> v5:
>  - Add patch 5, following Ville's suggestion to flag connectors_changed
>    instead of mode_changed for connectors using the AUX HDR interface.
>  - Patch 4 carries the Tested-by from Daniel Green.
> 
> v4:
>  - Reword the patch 1 commit message: the gamut metadata DIP exists
>    regardless of LSPCON; lspcon_write_infoframe() uses the same DIP.
>  - Patch 4 drops the luminance check instead of inverting it, since
>    INTEL_EDP_HDR_TCON_SDP_OVERRIDE_AUX already selects which value the
>    TCON uses.
>  - Added the Reviewed-by tags.
> 
> v3:
>  - Drop the LSPCON check from intel_dp_has_gamut_metadata_dip() and move it
>    to intel_dp_add_properties().
>  - Fold the checks into intel_dp_hdr_metadata_supported().
>  - Add the LSPCON DIP check as a separate patch.
> 
> v2:
>  - Do not skip the infoframe on LSPCON.
>  - Only attach the property when the Intel AUX HDR backlight interface is in
>    use, to avoid reading the untagged union.
> 
> Testing: CometLake-U (Gen9.5) laptop with a 3840x2160 10bpc eDP panel that
> advertises BT2020 + ST2084. With patches 1-4 applied the connector exposes
> HDR_OUTPUT_METADATA, GNOME 50 offers the HDR switch, the DP Colorspace
> property switches to BT2020_RGB with eotf PQ, and a 4K HDR10 HEVC file plays
> with VA-API while the output stays in BT2020/PQ. The TCON HDR backlight
> interface was already in use before the change. v6 passed i915.CI.BAT and
> i915.CI.Full. Patch 5 is compile-tested only; I have not re-run the runtime
> test for the patches 2 and 5 changes in v7.
> 
> Yitian Shao (5):
>   drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
>   drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
>   drm/i915/display: Check gamut metadata DIP support in LSPCON HDR
>     detection
>   drm/i915/dp: Always write the HDR content luminance
>   drm/i915/display: Force a full modeset on HDR metadata change

All pushed to drm-intel-next. Thanks.

> 
>  drivers/gpu/drm/i915/display/intel_atomic.c   | 18 +++++++++--
>  drivers/gpu/drm/i915/display/intel_dp.c       | 32 ++++++++++++++++---
>  .../drm/i915/display/intel_dp_aux_backlight.c |  9 ++++--
>  .../drm/i915/display/intel_dp_aux_backlight.h |  3 ++
>  drivers/gpu/drm/i915/display/intel_lspcon.c   |  5 +++
>  5 files changed, 58 insertions(+), 9 deletions(-)
> 
> -- 
> 2.53.0

-- 
Ville Syrjälä
Intel
