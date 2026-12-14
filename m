Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD67606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liOzibPx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0594A10F64E;
	Mon, 14 Dec 2026 13:46:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C9A310F665;
 Mon, 14 Dec 2026 13:46:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2EF0E611A7;
 Mon, 14 Dec 2026 13:46:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218591F01566;
 Mon, 14 Dec 2026 13:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797255988;
 bh=WNNF4PvHegDflHo0gbmykPwh0YDzyjZqpDpmEZbeb1U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=liOzibPxemrFB7G1MW35CdDna+vwj5rZOnCKjsCwF0f9ScN1rp+HOZypmJqE2E1C/
 h9IWoN3ufBOez/nbjPc0mzP5dTFjBRGTnouQHwXNRkdxNTokkJUjnHWxSWNVZ0lGW8
 Mhuohv5ruUzBHYzNn+woCG5Pe991PG94Rjqt8GNqYeIxQsefTgqFq8riN54N+b2ICl
 Oar9nzp1LGSa/7kFQeXxYAN/qiCNieKP2HCmyVOJX0iwS8yXkA14gl0dLjRj4o4Bc+
 s3uaNinjUMAbS5+6o1kbr4H3o8Tdo9rlXyOuWD8qE0tMmXnJaZROOucQJ5pWoo70cb
 vRvrHemNNmy1Q==
Message-ID: <sashiko-outbox-268636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214001603.9839-1-ward@jhvc.com>
References: <20261214001603.9839-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:46:27 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/gsc: stale proxy.init_failed retries failed fw
  upload in gsc_work()
- [Medium] drm/i915/gsc: intel_gsc_proxy_component_bound() races with
  MEI S3 rebind
--

commit c5135fa4e9f6d8ac44098c601d5345a5ff3d6f10
Author: Ward Vandewege <ward@jhvc.com>

drm/i915/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failures separately in
gsc->proxy.init_failed so that intel_gsc_uc_load_start() can reload GSC
firmware after S3 resets the hardware, skipping proxy setup unless the
MEI proxy component is bound.

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/=
i915/gt/uc/intel_gsc_uc.c
> index 3d3191deb0ab9..e1c9d4c725914 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> @@ -30,11 +30,14 @@ static void gsc_work(struct work_struct *work)
> =20
>  	if (actions & GSC_ACTION_FW_LOAD) {
>  		ret =3D intel_gsc_uc_fw_upload(gsc);
> -		if (!ret)
> -			/* setup proxy on a new load */
> -			actions |=3D GSC_ACTION_SW_PROXY;
> -		else if (ret !=3D -EEXIST)
> +		if (!ret) {
> +			/* setup proxy on a new load unless proxy init previously failed */
> +			if (!gsc->proxy.init_failed ||
> +			    intel_gsc_proxy_component_bound(gsc))
> +				actions |=3D GSC_ACTION_SW_PROXY;

[Severity: Medium]
Can intel_gsc_proxy_component_bound() race with asynchronous MEI client
rebind on S3 resume?

On every S3 suspend, mei_me_pci_suspend() -> mei_stop() unbinds
mei_gsc_proxy and clears gsc->proxy.component to NULL.  On resume,
mei_restart() rebinds it asynchronously via bus_rescan_work:

gsc_work()                            bus_rescan_work
intel_gsc_uc_fw_upload()
intel_gsc_proxy_component_bound()
  sees component =3D=3D NULL              <-- skips GSC_ACTION_SW_PROXY
gsc->fw -> LOAD_FAIL
                                      mei_gsc_proxy_probe()
                                        ...
                                        i915_gsc_proxy_component_bind()
                                          gsc->proxy.component =3D data

Once i915_gsc_proxy_component_bind() completes, nothing clears
gsc->proxy.init_failed or moves gsc->fw to INTEL_UC_FIRMWARE_RUNNING.

Even a later HECI2 proxy IRQ will not recover the status because that
transition is gated on GSC_ACTION_FW_LOAD, leaving proxy-dependent
features like HDCP 2.2 and PXP permanently disabled across S3 cycles.

> +		} else if (ret !=3D -EEXIST) {
>  			goto out_put;
> +		}

[Severity: Medium]
Should this error path clear gsc->proxy.init_failed when
intel_gsc_uc_fw_upload() fails?

If a post-S3 upload fails after an earlier proxy failure,
intel_gsc_uc_fw_upload() sets gsc->fw to INTEL_UC_FIRMWARE_LOAD_FAIL
while gsc->proxy.init_failed stays true.  Each later runtime or S3 resume
while GSC is in reset then misclassifies the error and retries the load.

Each retry repeats the 4MB upload preparation and up to 500ms synchronous
waits while holding the runtime PM wakeref, and regresses commit
59d3cfdd7f96 ("drm/i915: Do not attempt to load the GSC multiple times")
by risking repeated GSCCS hangs that GuC escalates to full GT resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214001603.9839=
-1-ward@jhvc.com?part=3D1
