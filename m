Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D6606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXSU3fAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE3F9112C8C;
	Thu,  3 Dec 2026 21:31:39 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44BEF112C86
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:31:33 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-862b273ed58so33508a34.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 13:31:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333492; cv=none;
 d=google.com; s=arc-20260327;
 b=k42E7ONMIeZS3EUo/wHpTRBgAjITl9wZCvCJ6zEl8Cp48rdB/mOW/tp2ivm3rGekfX
 HW+dr6pbBkLdCHmkWugKBLisJUWpd4Fqqr2jzBeYcwUXtPhZFVC+1k+o2dP2hsVtOCk0
 ZgE3fS9cxTFiODDoEsRFneUR80OvzwqLXQgtj9qb3FI8hrfeVVNV6RljzqQSGfHk2wST
 9n89mk3g8qVvqSUEa+cK8viibj760wuKmaU5Su7AFMl7FGmQO2xd49GvcZL5tMtbq02h
 d64mskkaPJbLQP0LU8wE1grYLgz8i8VkNPsewFPM80t+8Y9Pbx562Ar/ec1sckSmb/yE
 434w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 fh=iF4fBFu0KVFTLi0OwxtRxNKN44tfNJV5HfAojVLCkU4=;
 b=g6WzouVcx2/zNB4M4SgdCOdUcmuZz39FK9Ed+2pZST72rYCuY5CBgnNtXBybsOMOpT
 G/3tgkljdDc9oGMpgH7CwgJrD7ANmpSrq2VPd9Y5LswvCtBGwoEZQf4UarHotE+B7Irp
 j0fNLv/DqUE2GaQC/pe+xN9ADfkj/AewYAefaxnKFRG06j/y0CIa0hLVmNWCuTshp9QL
 eZl/7LhUeOICpr47cUGuVMF8vklWwLBzGBAJi1yIs+d/U5pITwUftccIJoqblTBbXPu0
 OXQI1UFNhVudlGHNAYn+/yQ1KQ1IPUTSY4H++Kgc8s3rWzPJ7A25GE14gy42bwLVFanR
 ghFg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796333492; x=1796938292; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 b=cXSU3fANPC2ajg0MRRFIXN8Ttt441OKbnM6BPTm4C/GqDvbAFsWNS9uaiX8Y7sYwxg
 LJh7ApqNCEyZrBS/ehie/fcsFXevJq2M35qyfyyjetCQsz2H07G91Mb/rZQLRL4Do3W2
 u9FdoCmsLIEIvPjX37vkn4FDaIQeL4qGf0HZI1pmhdIEEN2d+uUS7mxrkv5Jd26y3Tac
 9kfyO6rL5Cm792hvzrRSN2QUdl1rcjmsNU5Sn+L9WN5lai6Y1du9ch+rJLjsOTIBDZPd
 d/P7gowk8Gww9Nm3RKgBHJlOpQqVgghG80lOE3CVnONdUmXAUvZMJ+XP88Fps87cvnbe
 hTyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333492; x=1796938292;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 b=kFMtNerdjAHwMtaRFPEXYTo56OQUI1Gfeo4uaKDalCA6XDb0NE78XLPEI91ksmNGYP
 fjTn51QkIb/zUXdMUbRBOfi8kRV7Y6t53gYbviUKXz9sN14vup75gnIrLHglnG3vgIhF
 od1iiRAnvllk+lp2wEwuWkPZM5hZR3gvkZjcIwCco21NuGC0fEw4/EoK+e237n13vctj
 4I5o9QYo60/Y/pZpXuWuVimVqHIN+8qo8P9loaiU7e3V/HWCu1cdWsUVOyeD53NRz5OM
 cZ/ej2d6Vmm5YTjwppjYPLiDlsuQ/xlWpHnHvC+7gBPJVSGSY0LKE5e/WtppIe7goUVZ
 2htw==
X-Forwarded-Encrypted: i=1;
 AL+hErGVunbtu6iW80mgPALLkmuL4bbn2hSZmKT91+COx4hr5K/BHrCAb4cOkw1doeY5gYDwyFhy0VyxRLo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Cw+uYn9tY3JnNCIddpNad4DuMVLao7/5HS5tn7QSWRBMgDua+
 GHooU0k5bjBexFGLYI7eNsQ1mprvoUrXFuGTnEIT38kgMmiceo3q7vjaD+ny3p7qnDBEp89PQEE
 iCtZnwGreLc99xxe7FfZAa+7o+jJ2SpM=
X-Gm-Gg: AZFdTZcDgWn1HtXnuabhdJzV5tkAi/LcpFtSG+lVg8lGnFkI7bJi+ax/oqowZ2rwN/b
 E10wN/BS6RTaxWNtFIlTYk23JaHttvmyk9HXz9Y7B8ZhSz8SEf00WZG5jj9K2EE9Nuq41tNcQhB
 YT2i6TYvv5HeTWkSgDA/QU1KWVHpDU3ypmNCaYpGeytcH2x81GADpGk/3myePHFj7tjKagbYX33
 utsNe/QyQ32AphWkwd6gINJ9B5L0zM1fnuqRt1rkHQS4xPheSZy5h8L72eNPogwop3iAluCwJ7D
 b6wVSVxCZ9ipsFMdMQsqPd8VpCnzSRUC0mIgc43pfAWja2u6/XF9vcFgDZV0G/c0qKSZ9h1TFFL
 yjXY8qf82cSrED2+1sd/ehb3221g07N4MIlANJ2qDVLyfsBK6YlDHlOxfhfao+ncr1RxEROG1+v
 VIsSTXw3KCHqL0ZLec4tWWGr4Kkk/O0OueIP8K6WMEgfc4IcECL/oxB0A3bWk=
X-Received: by 2002:a05:6820:5291:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71be2d0c596mr2947008eaf.2.1796333492351; Thu, 03 Dec 2026
 13:31:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-85cdeb22ca-drm-amdgpu@mail.sdu.edu.cn>
In-Reply-To: <20261202-85cdeb22ca-drm-amdgpu@mail.sdu.edu.cn>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:31:21 -0500
X-Gm-Features: Aa3M54r5LfzmZ-vuk6wVJHh2EGtxJ6b5HXJYFRMAma3UTddYceF0fOWjkVywL1g
Message-ID: <CADnq5_M1yaqDUfmHzojo5-q1wGHHXw1GohS7S8Pb2x2PbAjCvQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Fix potential stale ACP domain on
 initialization failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
 simona@ffwll.ch, navid.emamdoost@gmail.com, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked and applied.  Thanks!

Alex

On Wed, Dec 2, 2026 at 7:46=E2=80=AFAM Guangshuo Li <liguangshuo@mail.sdu.e=
du.cn> wrote:
>
> The ACP initialization error paths free acp_genpd without removing its
> generic power domain. The global domain list can then reference freed
> storage.
>
> Remove the initialized domain before freeing it, and handle domain
> initialization failure without attempting to remove an unregistered
> domain.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 57be09c6e874 ("drm/amdgpu: fix multiple memory leaks in acp_hw_ini=
t")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_acp.c
> index f7dc385e6582..da3e249f40c7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
> @@ -254,7 +254,9 @@ static int acp_hw_init(struct amdgpu_ip_block *ip_blo=
ck)
>         adev->acp.acp_genpd->gpd.power_on =3D acp_poweron;
>         adev->acp.acp_genpd->adev =3D adev;
>
> -       pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
> +       r =3D pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
> +       if (r)
> +               goto free_genpd;
>         dmi_check_system(acp_quirk_table);
>         switch (acp_machine_id) {
>         case ST_JADEITE:
> @@ -498,6 +500,8 @@ static int acp_hw_init(struct amdgpu_ip_block *ip_blo=
ck)
>         kfree(adev->acp.i2s_pdata);
>         kfree(adev->acp.acp_res);
>         kfree(adev->acp.acp_cell);
> +       pm_genpd_remove(&adev->acp.acp_genpd->gpd);
> +free_genpd:
>         kfree(adev->acp.acp_genpd);
>         return r;
>  }
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
