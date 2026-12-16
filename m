Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5AE606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=mHMt0UWW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C18DD11281F;
	Wed, 16 Dec 2026 12:21:18 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F12F10E95A;
 Wed, 16 Dec 2026 12:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject
 :Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=VpTfj/aNzMCLz3w44tT0HL6vt5wZ9RpirSl0IAYGhao=; b=mHMt0UWWVRi0nGXHBaywrNQhFK
 CcgLpPWt3xyUM+AY0ZeHGVJAXBQvmPR3EeyqTscKx+ePfsFE8HdH3ShPKSrzSWziZlVNxDenG6HS5
 UbPz1/28QbeGLg/S8wH0023ntjmorhfPPSG7hMkU4E28x723lQt2HfBiSt4U+j0CS+d69tZ2w3GLn
 I7zfWu/a9BBzD5iz6TyFz6X4sfTzQfm7w+b+EiXAsRXetaGyb8UpOzY0WAKGlnWnB+iftsoRiGyWI
 N7G+bNMAK98W3sspoPBL8AtTSNm2Wxk5e9DR4pcTpGsYO31f177+kspb4x62m5BbiyUi2QZ7eyeNG
 wztDFH1A==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xdo0E-00000006Rat-3I55; Wed, 16 Dec 2026 12:21:02 +0000
Date: Wed, 16 Dec 2026 07:21:01 -0500
From: Ward Vandewege <ward@jhvc.com>
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 julia.filipchuk@intel.com, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com
Subject: Re: [PATCH] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
Message-ID: <ayKCLZwo3VtMAvqg@countzero.vandewege.net>
References: <20261214001645.9875-1-ward@jhvc.com>
 <131fa2bd-d502-4b16-a0a5-1d1279afa03c@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <131fa2bd-d502-4b16-a0a5-1d1279afa03c@intel.com>
X-URL: http://jhvc.com/
User-Agent: Mutt/2.2.13 (2024-03-09)
X-detected-kernel: by mail.pong.be: No match
X-Clacks-Overhead: GNU Terry Pratchett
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:50:28PM -0800, Ceraolo Spurio, Daniele wrote:
> 
> 
> On 12/13/2026 4:16 PM, Ward Vandewege wrote:
> > On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
> > for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
> > missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
> > Intel ME), gsc_work() marks &gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL.
> > 
> > Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
> > tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
> > resume, xe_gsc_load_start() currently returns early on
> > xe_uc_fw_is_in_error_state(&gsc->fw), leaving media GT1 pinned in gt-c0
> > (0% gt-c6) and preventing CPU package C-states deeper than PC2.
> > 
> > Track proxy initialization failure separately in gsc->proxy.init_failed
> > (checking gsc->proxy.component under gsc->proxy.mutex via
> > xe_gsc_proxy_component_bound()). When gsc->fw is in error solely due to
> > a prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
> > back in reset, allow xe_gsc_load_start() to reload GSC firmware while
> > skipping another 20s proxy bind wait unless the MEI proxy component has
> > bound. Update the stale comment in xe_gsc_load_start() accordingly.
> > 
> > Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
> > Signed-off-by: Ward Vandewege <ward@jhvc.com>
> > ---
> > Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> > NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
> > GT1 gt-c6 (~100%) and PC8 (~75-76%).
> > 
> > Note: An AI coding assistant was used to assist with source analysis and
> > drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> > run and verified on physical hardware by the author.
> > 
> >   drivers/gpu/drm/xe/xe_gsc.c       | 37 ++++++++++++++++++++++++-------
> >   drivers/gpu/drm/xe/xe_gsc_proxy.c | 11 +++++++++
> >   drivers/gpu/drm/xe/xe_gsc_proxy.h |  1 +
> >   drivers/gpu/drm/xe/xe_gsc_types.h |  2 ++
> >   4 files changed, 43 insertions(+), 8 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> > index 8edb8cee3cbd..1b156a89524c 100644
> > --- a/drivers/gpu/drm/xe/xe_gsc.c
> > +++ b/drivers/gpu/drm/xe/xe_gsc.c
> > @@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
> >   			      HECI1_FWSTS1_INIT_COMPLETE;
> >   }
> > +static bool gsc_fw_is_in_reset(struct xe_gt *gt)
> > +{
> > +	u32 fwsts1 = xe_mmio_read32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
> > +
> > +	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
> > +	       HECI1_FWSTS1_CURRENT_STATE_RESET;
> > +}
> > +
> >   static int gsc_fw_wait(struct xe_gt *gt)
> >   {
> >   	/*
> > @@ -299,10 +307,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
> >   	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
> >   		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
> > +	if (gsc->proxy.init_failed && !xe_gsc_proxy_component_bound(gsc)) {
> 
> Anything that can cause a proxy init failure is very unlikely to be fixed by
> an S3 cycle, so IMO we should just not re-attempt the proxy_init after a
> failure and the xe_gsc_proxy_component_bound() check should be dropped from
> here. More on that check below.

Makes sense, much cleaner -- I'll drop xe_gsc_proxy_component_bound() and send a v2.

Thanks,
Ward.

