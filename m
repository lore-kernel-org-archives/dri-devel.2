Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A390606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=qp4cze18
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D73110E9E1;
	Sun, 27 Dec 2026 16:36:53 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F041310E9E6;
 Sun, 27 Dec 2026 16:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject
 :Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=fQaXlnCL/heTmBdNiotJB9Do3VYtrDQBLnHj+qutAzY=; b=qp4cze18MMSCRcfsnaGr34VfEo
 isy1VMtf4kXl3SVRYjDEM7pQYDD3fm+H9aIDw3SmJ37vZ4rg6KTJcbFmKBbmDPwLCdkLt5+JXIWFx
 TtJkaXboMsCCG2XWegPKUoraBmO1yJCsReCuR5VioE8aAT2l+OE1VyoGOBFQeXXaL6mw2pZ6cFIZe
 Df7Sg5L8uqfkuczqbmUcPqMrKYUuZwzAVce9U5NgbfTXofqxC+P5bqjQgr+onKvCWLyM8McFIDTKy
 oSwgxaNSag2gLKLafxvRT7rRRW8QUGrneD0YERN1F8iq9tsR7CRC2gbi4mU1ftJmbkQq3IbGJXJ7o
 Rrp2vWLQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xhrEi-000000074A9-3FXM; Sun, 27 Dec 2026 16:36:44 +0000
Date: Sun, 27 Dec 2026 11:36:44 -0500
From: Ward Vandewege <ward@jhvc.com>
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 jonathan.cavitt@intel.com, alan.previn.teres.alexis@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com
Subject: Re: [PATCH v2] drm/i915/gsc: reload GSC FW after S3 when proxy init
 failed
Message-ID: <azE-nG_N26kMB5Yc@countzero.vandewege.net>
References: <20261218035554.6224-1-ward@jhvc.com>
 <895b06fb-3657-4379-9786-8cac38b71b74@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <895b06fb-3657-4379-9786-8cac38b71b74@intel.com>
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

On Tue, Dec 22, 2026 at 04:47:28PM -0800, Ceraolo Spurio, Daniele wrote:
> 
> 
> On 12/17/2026 7:55 PM, Ward Vandewege wrote:
> > On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
> > for MC6/RC6 entry. When GSC proxy initialization fails on boot (e.g.,
> > missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
> > Intel ME), gsc_work() marks &gsc->fw as INTEL_UC_FIRMWARE_LOAD_FAIL.
> > 
> > Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
> > tile and resets GSC hardware (HECI1 FWSTS1 returns to 0). On resume,
> > intel_gsc_uc_load_start() currently returns early on
> > intel_uc_fw_is_in_error(&gsc->fw) and skips reloading GSC firmware,
> > leaving media GT1 pinned at 0% RC6 and preventing CPU package C-states
> > deeper than PC2.
> > 
> > Track proxy initialization failure separately in gsc->proxy.init_failed
> > (protected by gt->irq_lock). When gsc->fw is in error solely due to a
> > prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
> > back in reset, allow intel_gsc_uc_load_start() to reload GSC firmware
> > while keeping &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL and skipping
> > proxy initialization on subsequent reloads. Clear gsc->proxy.init_failed
> > if a subsequent firmware upload fails so upload failures are not retried
> > repeatedly.
> > 
> > Fixes: 59d3cfdd7f96 ("drm/i915: Do not attempt to load the GSC multiple times")
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
> > Signed-off-by: Ward Vandewege <ward@jhvc.com>
> > ---
> > v2:
> > - Drop intel_gsc_proxy_component_bound() and never re-attempt proxy init
> >    after a prior proxy init failure (following Daniele's xe review and
> >    Sashiko's MEI async rebind race report).
> > - Clear gsc->proxy.init_failed when a subsequent firmware upload fails so
> >    upload failures are not retried repeatedly (Sashiko).
> > - Keep &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL across proxy-failed
> >    reloads and protect gsc->proxy.init_failed under gt->irq_lock.
> 
> Regarding the keeping of &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL, I think a
> better approach would be to change the callers outside of the GSC file to
> check intel_gsc_uc_fw_proxy_get_status instead, updating it to also check
> proxy.init_failed. That way we don't have to handle the case where we reload
> the firmware while intel_uc_fw_is_in_error is still true.
> 
> > 
> > Tested v2 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> > NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
> > RC6 ~100% and CPU PC8 ~73-77% after both resumes, with clean HuC
> > re-authentication and GSC reload without proxy.
> > 
> > Note: My address is not yet on the CI allowlist, so Patchwork will not
> > auto-trigger CI; a manual retest from a Patchwork project owner would be
> > appreciated once v2 looks good.
> > 
> > Note: An AI coding assistant was used to assist with source analysis and
> > drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> > run and verified on physical hardware by the author.
> > 
> > Dependency note: On MTL i915, full post-S3 HuC re-authentication and GT1
> > RC6 recovery also depend on two companion i915 patches submitted
> > separately ("drm/i915/gsc: re-enable GSCCS idle messaging on reset and
> > S3 resume" and "drm/i915/gsc: zero MTL HECI header before emitting
> > command", which has Reviewed-by and passed i915.CI.BAT / i915.CI.Full).
> > 
> >   drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c | 22 ++++++++++--
> >   drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h |  1 +
> >   drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c | 41 +++++++++++++++++++----
> >   drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h |  1 +
> >   4 files changed, 57 insertions(+), 8 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> > index d550eb6edfb8..1dcd76d24e80 100644
> > --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> > +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> > @@ -65,6 +65,11 @@ bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc)
> >   	       HECI1_FWSTS1_INIT_COMPLETE;
> >   }
> > +bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc)
> > +{
> > +	return gsc_is_in_reset(gsc_uc_to_gt(gsc)->uncore);
> > +}
> > +
> >   static inline u32 cpd_entry_offset(const struct intel_gsc_cpd_entry *entry)
> >   {
> >   	return entry->offset & INTEL_GSC_CPD_ENTRY_OFFSET_MASK;
> > @@ -445,11 +450,17 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
> >   {
> >   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
> >   	struct intel_uc_fw *gsc_fw = &gsc->fw;
> > +	bool proxy_failed;
> >   	int err;
> > +	spin_lock_irq(gt->irq_lock);
> > +	proxy_failed = gsc->proxy.init_failed;
> > +	spin_unlock_irq(gt->irq_lock);
> 
> Same as with the Xe patch, I can't see a use-case where we need the locking
> around gsc->proxy.init_failed, but if there is one then this code won't work
> since the state can change after unlock.
> 
> > +
> >   	/* check current fw status */
> >   	if (intel_gsc_uc_fw_init_done(gsc)) {
> > -		if (GEM_WARN_ON(!intel_uc_fw_is_loaded(gsc_fw)))
> > +		if (!proxy_failed &&
> > +		    GEM_WARN_ON(!intel_uc_fw_is_loaded(gsc_fw)))
> >   			intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
> >   		return -EEXIST;
> >   	}
> > @@ -508,7 +519,8 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
> >   		goto fail;
> >   	/* FW is not fully operational until we enable SW proxy */
> > -	intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
> > +	if (!proxy_failed)
> > +		intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
> >   	gt_info(gt, "Loaded GSC firmware %s (cv%u.%u, r%u.%u.%u.%u, svn %u)\n",
> >   		gsc_fw->file_selected.path,
> > @@ -520,5 +532,11 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
> >   	return 0;
> >   fail:
> > +	if (proxy_failed) {
> > +		gt_err(gt, "Failed to reload GSC firmware %s %pe\n",
> > +		       gsc_fw->file_selected.path, ERR_PTR(err));
> > +		return err;
> > +	}
> > +
> >   	return intel_uc_fw_mark_load_failed(gsc_fw, err);
> >   }
> > diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> > index bc9dd0de8aaf..fd6125c47285 100644
> > --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> > +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> > @@ -15,6 +15,7 @@ struct intel_uncore;
> >   int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, size_t size);
> >   int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc);
> >   bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc);
> > +bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc);
> >   bool intel_gsc_uc_fw_proxy_init_done(struct intel_gsc_uc *gsc, bool needs_wakeref);
> >   int intel_gsc_uc_fw_proxy_get_status(struct intel_gsc_uc *gsc);
> > diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> > index 3d3191deb0ab..716d1a0c38ac 100644
> > --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> > +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> > @@ -18,6 +18,7 @@ static void gsc_work(struct work_struct *work)
> >   	struct intel_gsc_uc *gsc = container_of(work, typeof(*gsc), work);
> >   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
> >   	intel_wakeref_t wakeref;
> > +	bool proxy_failed;
> >   	u32 actions;
> >   	int ret;
> > @@ -26,15 +27,23 @@ static void gsc_work(struct work_struct *work)
> >   	spin_lock_irq(gt->irq_lock);
> >   	actions = gsc->gsc_work_actions;
> >   	gsc->gsc_work_actions = 0;
> > +	proxy_failed = gsc->proxy.init_failed;
> >   	spin_unlock_irq(gt->irq_lock);
> >   	if (actions & GSC_ACTION_FW_LOAD) {
> >   		ret = intel_gsc_uc_fw_upload(gsc);
> > -		if (!ret)
> > -			/* setup proxy on a new load */
> > -			actions |= GSC_ACTION_SW_PROXY;
> > -		else if (ret != -EEXIST)
> > +		if (!ret) {
> > +			/* setup proxy on a new load unless proxy init previously failed */
> > +			if (!proxy_failed)
> > +				actions |= GSC_ACTION_SW_PROXY;
> > +		} else if (ret != -EEXIST) {
> > +			if (proxy_failed) {
> > +				spin_lock_irq(gt->irq_lock);
> > +				gsc->proxy.init_failed = false;
> 
> Please add a comment to explain why we clear this variable here since it is
> not intuitive.

Thanks for the review! I just sent v3 updating
intel_gsc_uc_fw_proxy_get_status() and pxp_required_fw_failed(), dropping the
spinlock, and adding the comment on upload failure.

Thanks,
Ward.

> > +				spin_unlock_irq(gt->irq_lock);
> > +			}
> >   			goto out_put;
> > +		}
> >   		/*
> >   		 * The HuC auth can be done both before or after the proxy init;
> > @@ -53,6 +62,10 @@ static void gsc_work(struct work_struct *work)
> >   		if (intel_uc_uses_huc(&gt->uc) &&
> >   		    intel_huc_is_authenticated(&gt->uc.huc, INTEL_HUC_AUTH_BY_GUC))
> >   			intel_huc_auth(&gt->uc.huc, INTEL_HUC_AUTH_BY_GSC);
> > +
> > +		if (!ret && proxy_failed)
> > +			gt_info(gt,
> > +				"GSC FW reloaded without proxy (previous proxy init failed)\n");
> >   	}
> >   	if (actions & GSC_ACTION_SW_PROXY) {
> > @@ -69,6 +82,9 @@ static void gsc_work(struct work_struct *work)
> >   				 * step has failed so mark GSC as not usable after this
> >   				 */
> >   				gt_err(gt, "GSC proxy handler failed to init\n");
> > +				spin_lock_irq(gt->irq_lock);
> > +				gsc->proxy.init_failed = true;
> > +				spin_unlock_irq(gt->irq_lock);
> >   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
> >   			}
> >   			goto out_put;
> > @@ -86,6 +102,9 @@ static void gsc_work(struct work_struct *work)
> >   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_RUNNING);
> >   			} else {
> >   				gt_err(gt, "GSC status reports proxy init not complete\n");
> > +				spin_lock_irq(gt->irq_lock);
> > +				gsc->proxy.init_failed = true;
> > +				spin_unlock_irq(gt->irq_lock);
> >   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
> >   			}
> >   		}
> > @@ -302,11 +321,21 @@ void intel_gsc_uc_load_start(struct intel_gsc_uc *gsc)
> >   {
> >   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
> > -	if (!intel_uc_fw_is_loadable(&gsc->fw) || intel_uc_fw_is_in_error(&gsc->fw))
> > +	if (!intel_uc_fw_is_loadable(&gsc->fw))
> >   		return;
> > -	if (intel_gsc_uc_fw_init_done(gsc))
> > +	if (intel_uc_fw_is_in_error(&gsc->fw)) {
> > +		bool proxy_failed;
> > +
> > +		spin_lock_irq(gt->irq_lock);
> > +		proxy_failed = gsc->proxy.init_failed;
> > +		spin_unlock_irq(gt->irq_lock);
> > +
> > +		if (!proxy_failed || !intel_gsc_uc_fw_is_in_reset(gsc))
> > +			return;
> > +	} else if (intel_gsc_uc_fw_init_done(gsc)) {
> >   		return;
> > +	}
> >   	spin_lock_irq(gt->irq_lock);
> >   	gsc->gsc_work_actions |= GSC_ACTION_FW_LOAD;
> > diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> > index c8082cf200fc..6a75ce119da4 100644
> > --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> > +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> > @@ -50,6 +50,7 @@ struct intel_gsc_uc {
> >   	struct {
> >   		struct i915_gsc_proxy_component *component;
> >   		bool component_added;
> > +		bool init_failed; /* protected by gt->irq_lock */
> >   		struct i915_vma *vma;
> >   		void *to_gsc;
> >   		void *to_csme;
> 
