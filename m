Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5675B606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=brygzCDb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBAC910E130;
	Wed, 16 Dec 2026 03:45:24 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BAE810E0CC;
 Wed, 16 Dec 2026 03:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject
 :Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=XT4rCrG0tXf9QAiHgR+t7/PofEVs2ydGqudiDiRAlOs=; b=brygzCDbjNRQO53GF+ZKdiuEDA
 57mk30y2wOKBJaaJZhMNyEasdL/CYI27vr1gZ1Be3r/oJHULiH66VQZIBE7X7P6RK2LsaODVLf3GD
 kBudkHx2nyUUcSvnGgkmHBVezCM+PShrUWODRP8lu6WcBoPNzFuhq0LgA3lKmgeIWM3pj/5HF3QzZ
 PsxFPaQVR9z1gnGXZrYVJAljVfByRN8WuifpjFMg+nSU66QeBLaUUIETFGrBxOjOiAyXCQNnjXWMN
 HQkbqZ2OT/ztgLeJ2SeN2tYSAa2BKg3Azr0Wwhfh0gGgRMid+iXmoZsdFhVB1bs3YcC/qadXplI//
 bB6ZBjUw==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xdfx4-00000006BZJ-3MCe; Wed, 16 Dec 2026 03:45:14 +0000
Date: Tue, 15 Dec 2026 22:45:14 -0500
From: Ward Vandewege <ward@jhvc.com>
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 suraj.kandpal@intel.com, alan.previn.teres.alexis@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com
Subject: Re: [PATCH] drm/i915/gsc: zero MTL HECI header before emitting command
Message-ID: <ayIJSn9m6P_bVHr2@countzero.vandewege.net>
References: <20261213234142.9060-1-ward@jhvc.com>
 <d29c1bae-3d33-47c3-90f4-304b2c54e79d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d29c1bae-3d33-47c3-90f4-304b2c54e79d@intel.com>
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:56:50PM -0800, Ceraolo Spurio, Daniele wrote:
> On 12/13/2026 3:41 PM, Ward Vandewege wrote:
> > Unlike xe_gsc_emit_header(), intel_gsc_uc_heci_cmd_emit_mtl_header()
> > does not zero struct intel_gsc_mtl_header before populating fields,
> > leaving gsc_message_handle, flags, and status untouched.
> >
> > intel_huc_fw_auth_via_gsccs() reuses huc->heci_pkt without memsetting
> > the header beforehand (since commit 08872cb13a71 ("drm/i915/mtl/huc:
> > auth HuC via GSC")). When HuC auth receives GSC_OUTFLAG_MSG_PENDING on
>
> Are you actually observing GSC_OUTFLAG_MSG_PENDING being returned by the GSC
> for the HuC load? If so, is it happening every time or only sometimes? I
> coded the handling of that to be future-proof, but that wasn't actually an
> expected return for HuC auth on MTL.
>
> No problem with the code change itself, but I want to understand what's
> happening to make sure we're not just hiding some other issue.

Yes -- I instrumented intel_huc_fw_auth_via_gsccs() to confirm directly,
and it happens every time (both cold boot and post-S3).

For context, this is on MTL-P (8086:7d55) with Intel ME disabled in
firmware (Dasharo coreboot), running mtl_gsc_1.bin r102.1.15.1926 and
mtl_huc_gsc.bin 8.5.4. I haven't tested with ME enabled, so I don't know
whether disabled ME plays a role or if it's normal for this GSC FW build.

Trace from cold boot + one S3 cycle with this patch applied (logging
msg_in->header before intel_gsc_uc_heci_cmd_emit_mtl_header(), and
msg_out->header after each submit):

  [    5.636161] i915 0000:00:02.0: [drm] GT1: Loaded GSC firmware i915/mtl_gsc_1.bin (cv1.0, r102.1.15.1926, svn 1)
  [    5.636183] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth pre-emit: in_handle=0x0 in_flags=0x0 in_status=0x0
  [    5.656393] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 0: in_handle=0x0 out_flags=0x1 out_handle=0x8215ef2248f7d94a out_status=0x0 out_size=36
  [    5.720947] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 1: in_handle=0x8215ef2248f7d94a out_flags=0x0 out_handle=0x0 out_status=0x0 out_size=52
  [    5.720959] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth reply: huc_out.status=0x0
  [    5.721261] i915 0000:00:02.0: [drm] GT1: HuC: authenticated for all workloads

  [  223.298768] i915 0000:00:02.0: [drm] GT1: Loaded GSC firmware i915/mtl_gsc_1.bin (cv1.0, r102.1.15.1926, svn 1)
  [  223.298784] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth pre-emit: in_handle=0x8215ef2248f7d94a in_flags=0x0 in_status=0x0
  [  223.318549] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 0: in_handle=0x0 out_flags=0x1 out_handle=0xdb40adabb9760bfb out_status=0x0 out_size=36
  [  223.383286] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 1: in_handle=0xdb40adabb9760bfb out_flags=0x0 out_handle=0x0 out_status=0x0 out_size=52
  [  223.383293] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth reply: huc_out.status=0x0
  [  223.383510] i915 0000:00:02.0: [drm] GT1: HuC: authenticated for all workloads

Attempt 0 consistently takes ~20 ms before returning out_flags=0x1
(GSC_OUTFLAG_MSG_PENDING) with out_status=0x0 and a non-zero handle;
attempt 1 (after msleep(50)) then completes cleanly with out_status=0x0
and huc_out.status=0x0. The same ~85 ms GSC-load-to-HuC-auth delta shows
up across all 15 earlier i915 runs (14 at 84.3-84.9 ms, 1 cold boot at
95.6 ms) and all 5 xe runs (84.3-85.3 ms) on this laptop.

(Also, Patchwork noted my address isn't on the CI allowlist -- if this looks
good to you, could you trigger a CI retest on Patchwork?)

Thanks,
Ward.

