Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5205606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMeQwsrG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A25010E8D8;
	Mon, 21 Dec 2026 09:23:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E672D10E8D8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:23:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E485B6120E;
 Mon, 21 Dec 2026 09:23:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889EE1F000D9;
 Mon, 21 Dec 2026 09:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845013;
 bh=cuIzG9quMUCJSkOawiKIIeSu/VcjV/psZ2dV4h23HvE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QMeQwsrGEtER2K2GFKbSXBKfalMhDtAXY8MMjMAEqcE6lJ99oChQ58s227CfVMrEE
 2r1+ZsWojNp3xl7lIDchyI7UPtF0BsmscMPDWs7p6SSQyN8NsOBaikx+Fn6vHRoDK6
 ycg6cM09JWyntVbVyxep15QB7p9wNOsf6+Dmxop/lJPzhxZdt5QYHIz+ivXTPo6tMg
 IiKeLBlt1BYAUhYMbh+N6rcJ5d8j+yvc7Z0a5awi3N2jystnljchpwTnqf/2uMNhJs
 LLYLd5IcATg/18GPnQIr8B36UteTm9jl2hjlAI698OKBup23gpg5XxPJXtcZfCyzQ5
 nEZvtpcA+oE1w==
Message-ID: <sashiko-outbox-281333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres
 only
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:23:33 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: unused write-only pdev field in struct
  msm_dp_audio_private
--

commit 7c9dd57db3c345e145cb30e7b815c70083182d8f
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/dp: free the audio structure with devres only

This commit removes msm_dp_audio_put() and
msm_dp_display_deinit_sub_modules() so that the devres-allocated
msm_dp_audio_private structure is released by devres alone.

> diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/d=
p_audio.c
> index 4828b4399aaa4..16bcb2407d399 100644
> --- a/drivers/gpu/drm/msm/dp/dp_audio.c
> +++ b/drivers/gpu/drm/msm/dp/dp_audio.c
> @@ -363,15 +363,3 @@ struct msm_dp_audio *msm_dp_audio_get(struct platfor=
m_device *pdev,
>  error:
>  	return ERR_PTR(rc);
>  }
> -
> -void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio)
> -{
> -	struct msm_dp_audio_private *audio;
> -
> -	if (!msm_dp_audio)
> -		return;
> -
> -	audio =3D container_of(msm_dp_audio, struct msm_dp_audio_private, msm_d=
p_audio);
> -
> -	devm_kfree(&audio->pdev->dev, audio);
> -}

[Severity: Low]
Can struct msm_dp_audio_private drop its pdev field now?

msm_dp_audio_put() was the only reader of audio->pdev.  With it gone,
msm_dp_audio_get() still stores audio->pdev =3D pdev, leaving a write-only
pointer field in struct msm_dp_audio_private.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D2
