Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6511606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOJ+ab7a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 259AF112C5A;
	Thu,  3 Dec 2026 21:28:52 +0000 (UTC)
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com
 [209.85.210.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74CF8112C5A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:28:45 +0000 (UTC)
Received: by mail-ot1-f44.google.com with SMTP id
 46e09a7af769-7f421638271so30176a34.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 13:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333324; cv=none;
 d=google.com; s=arc-20260327;
 b=ICDhtvfsT5j6c1jSxc/RJb98PkXDuYo9W1iUzponZ7jZuFdqPSTwLD8U+8ofUNj7ng
 GKgQ/ZPB2DQRxbiJzNMsYhw1T5fPKHcGbBz0a8htu/2MWfO8b2rnZhoVwWYq6bnxLa39
 JuMv5v0l1jN5emv6JiZedKog87B0s1hLhs1jM2W0dLeE97eSplhfDo74r+e6S2safDB1
 BrxKMzjB1H7734/tgKfpAicRA5BsDuEVx0vifHpYHZH9FpsjFyZZEs0LyrPoZlwKFex+
 fVLMqu5uF716/236tj4W7t0FGYesVjxFwKCGtKeQcXhWutDFx540slFETB58E9/CVnJ8
 8P6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 fh=faTQsPLGrtT/hahixBEcWcKR+QIFOdagizHnM6+nPmo=;
 b=sEQOxGcrsKjlNDkyHJPSEygre5ebBQ/Sm+asTAL0vmtvjIJp4whD8Ci2sb+1ISDdwr
 Ae19qo50HekC1AhBVaktuAhb5c0POObjBU0E4Qm67A2tms+waNQgVRtjhqvDvOXv3Nvq
 5J1ZjHLVf6D8sn9ciFUddXcsWmgFNXv7NOT2V2ifWntN6JhQWGi0xlZeefrKWxnPd0Xu
 C5gkbcvPpZKSQguFu9x5dKWuHuOPfY32szWcR0kZyTKy6sdeg/F/cCOm+JJ0od4f2SUX
 8Tc8QIU+YbTHdi8nsSruRQ/w8C0LlK+KhXeaoTmXTWsSyy7XSd0j/9HuLCe37nTp0+Dd
 AUrQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796333324; x=1796938124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 b=vOJ+ab7a2KLbWXd2000g+AK4MyFsztFnPH4/ktkiRFE1iwCqtpVEoeuPzjUohC4bKt
 vSKVTo8snVPV4ojdoifN0qycugU73wkvQ0TFzHz0E9jO6O/dwgbrax+phQGPDROy9Rt2
 w3fw7aglE9ZoKikGxFo5BEhuf6i4KdBfXVkt1YO7EdIUQsgjf6Hp2rIFRgijRYZ00o+j
 Jty5AcNGSwYu+b3tfRKCxT77HFjoju7JxOxRKAkae6JrZXoBGGFaz1qNQr1VZbiPWPVo
 aZRWz2562JxzVGpobEulpPVMBpHpjomdKLZHhakHNhrjypeRSBkYqb9p+OL4V6LwGdH4
 O6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333324; x=1796938124;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 b=koKXyWRTkZvQPje+XhiqJldlw3+VreDx2f4SpkjHMiG352nNUne4Zd1I34lwnaPtyf
 MkJW61YCFDS+zXhF09didMOlE0j1kZQITWpaNX798X3nyIatPu5rYYJiNxCifcie1OTl
 l32PajHuTpAfwesENmwnd7cCLOPni0GYrWviBhb6o+aV8nQenBJs64cEWNRSi42mNIch
 j2Kl25zXvgfSQesFcNLsa2xendD2PMsUPy7UCZPWlN7MrYyMgN+Z/68PyYIsE1SiOJch
 Tv9LMWYLzfiADu4xmut8n7s5PnETtY/7WUp3vitgDlhyBzT+bpcbsQhSLItJLw4JOJxq
 vyIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGNHYDUJ24D/uqUjIHmT7A9zWV2HrJLclCHGgpPDX2L0p/SGjLsTD1B1NCfdgCRcE+1VLbLen5Vvtw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Rs0KuYdjkQp05fdX9HDCQ21jqUDDFpGWtAxFbdCDqKFc9LxOE
 cUxKe/wya9I8hocgPUF9fh2PWQ39nbUpOoZpJITwAiBPYerzfk41t7WBpIFe/8TNaSwqKRIm2t0
 q3pZWc132+uZ8Ih1qKBUXO31AHAVoBJk=
X-Gm-Gg: AZFdTZfmGkjNLQhJFCNfnYdxgr634m3rggNkT/hajxlW5L5n5Ngb5Aeko0wXibeiW6i
 tBAS+eq74WPOdXioA0HsBBGBbqBgKnd16yC8dXLUav4/Fj64cfXenKLnt39aEfB4zZeicCKNjPu
 aBK4914Jnyrieg0UUh81MZ20ExSA5QfVvezQquCPNPElBYgVKNWQ17StGDtu9bSxPMrvdEUbT1b
 BJc34jZpE2MbULkcOkGMdoAhRll+PemcPBmT87bcip5QGxFevErm45VwdKi++d2tgAF6xxRZ1bA
 3qz4WxcNM9iQlMJ/avqPqtlYeIz2uid7zXId6J1jqjzM5C4FgephYjrfBIIlY/RKZXs+P4z1SLP
 4mymDIftZEt8DOPXxrPNnTAyH+Tp89PIwwWljpAWmSKrr5EygJhRcuJoUZBPf19ywdMyZDBPyRp
 dgTBvSPCF5CvotIqL3sz/2ErPlkYjXydZeJdYBWcAlDlpFNq5S94/AABJ9Uts=
X-Received: by 2002:a05:6830:388a:b0:805:98ae:2160 with SMTP id
 46e09a7af769-863f8985d53mr129015a34.2.1796333324608; Thu, 03 Dec 2026
 13:28:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203010347.19707-1-pavee.zheng@gmail.com>
In-Reply-To: <20261203010347.19707-1-pavee.zheng@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:28:33 -0500
X-Gm-Features: Aa3M54pheCXNnxnKdNrvy6eq2pS12Z-MrNIdx5By4iJ0lUloytaQTdAgkHiCMWs
Message-ID: <CADnq5_P88HoshOfEu02SyAzn2r5ktwf+9se+pcqcHpigdRubTw@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 George Zhang <george.zhang@amd.com>, 
 Wayne Lin <Wayne.Lin@amd.com>, James Lin <pinglei.lin@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:11=E2=80=AFAM Pavee Zheng <pavee.zheng@gmail.com> =
wrote:
>
> Add the missing trailing colons to the inline kernel-doc member comments
> for @sw_counter_lock and @use_sw_vblank_counter in struct
> amdgpu_display_manager. Without the colons, kernel-doc fails to parse
> both member descriptions and emits four warnings when processing
> Documentation/gpu/amdgpu/display/display-manager.rst:
>
>   492: Incorrect use of kernel-doc format: * @sw_counter_lock
>   499: Incorrect use of kernel-doc format: * @use_sw_vblank_counter
>   809: struct member 'sw_counter_lock' not described in
>        'amdgpu_display_manager'
>   809: struct member 'use_sw_vblank_counter' not described in
>        'amdgpu_display_manager'
>
> Detected with tools/docs/kernel-doc and an AI coding assistant
> (Antigravity/Gemini), which was also used to check sibling files and
> draft this patch and commit message. Verified in a Linux container
> (Sphinx 9.0.4) with "make SPHINXDIRS=3Dgpu/amdgpu/display htmldocs"
> (4 warnings on amdgpu_dm.h before, 0 after; verified rendered HTML for
> both members), tools/docs/kernel-doc -none -internal -Wall -Werror, and
> scripts/checkpatch.pl --strict. Full-tree "make htmldocs" and kernel C
> compilation were not run.
>
> Fixes: e2c1e6c20106 ("drm/amd/display: Queue vblank control work to sleep=
able context")
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Acked and applied.  Thanks!

Alex

> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index ad7e7d1a5051..c34185641695 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -490,14 +490,14 @@ struct amdgpu_display_manager {
>         struct mutex dc_lock;
>
>         /**
> -        * @sw_counter_lock
> +        * @sw_counter_lock:
>          *
>          * Guards sw_vblank counter.
>          */
>         spinlock_t sw_counter_lock;
>
>         /**
> -        * @use_sw_vblank_counter
> +        * @use_sw_vblank_counter:
>          *
>          * use sw vblank counter instead of hw vblank counter. Can only b=
e set
>          * under dc_lock and sw_counter_lock.
> --
> 2.54.0 (Apple Git-157)
>
