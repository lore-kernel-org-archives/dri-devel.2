Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1E4606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bbg+txN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 498CC10E921;
	Mon, 30 Nov 2026 16:47:20 +0000 (UTC)
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com
 [209.85.167.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7337110E16C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:47:13 +0000 (UTC)
Received: by mail-oi1-f181.google.com with SMTP id
 5614622812f47-4b2b01478d0so320378b6e.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057232; cv=none;
 d=google.com; s=arc-20260327;
 b=oP7FQteNpEFulIaa/jHLeJE6WGmL8hb91WTrXzDTL1fQOrL5AUtYrRidwYDHkUPkTP
 UtmZm0jU7qdH/HcNKQ4DFSFiqFbQwG8Wb3OnmF9xDhbOE5ZLZHhdtBZrIo6oL5ZKH9G0
 Bn8ixuCTkQ/U7eOAdZedjEYVN9T9j4I0axmPb8yslq1ODTluDX24HAG6dCVYTvR6vRfx
 ksmfY9obtZSzw6Whwkscli8oxLMjWAkGESyW6NlfC87k0zdcwZjblruep2l42aYa9X9A
 pKmboF7izTCO+s8cZrQ4+DVisFDLF9Qgwls5NobzQrEj43CjQC0znuWghRkv2Jn/Sch/
 3ENA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 fh=cx/ZZKXfLssgoiVShXCW9ursZkFSGNWdiz93xH9f2bU=;
 b=CfhriE4ykc9GjM9qcF1NDjvJa4llOR2PwExsuzGtXmdagtG45Gg3GF2YeqEaYxjNYR
 DilBUZ+22/+gTQ1PtIV7OFUJLH+ZpT4N3kvR2Gbvycmvpo1IRizgB49hL1t2ViigPv8W
 hYqJk8/Pi7XOXDuRVQr9PN+nG1EjE5mjd77kiSW0wvYGM+xVJOIm2MdE28J5X14piq7K
 I6W3e9iBvp8oJk3EMYMpulSKj5LQoCx7mWCoWfI3PuQcxZnJKYZVul02dpTGKfL07pRs
 DWlMbkm/0Q5GsU0J0aVdnWoIBHE9GYpEzDe35jwSN96G6FGj1HXWTr72puFA5yd5FLAk
 9LZQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057232; x=1796662032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 b=Bbg+txN/PJ9HPL8MuO3HV82ZkxwkvSaMBC5zuLfd1wzQHC3U12wrWYUcpqqjDO3Dt+
 nExoHz0n5rwt4aLeUQF/URmiOuCu3SIL4tJV/Ws3hgjER4c9rwHafcxePaQJhTH7raIG
 pSepXQtg9qe8qMzgSVgrFgQH63aJ78p1l3+0LRd9AM31fQkaOR2Vl6/88A7WBUojIYYZ
 1INPCwlIiFcpf1mpwKvPf/cd03DzrEyWkzz37PmUrWL3HUkIqOLgrzZBFguX3vI6vNAC
 qsmH2A+VkN/30IfqG9oBi+VwXFhyTIkvgDRXq/Hs93V8oA+41j1Ze8bThszAhILAre9v
 qOrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057232; x=1796662032;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 b=UcN+PPGbDqlDmom3Tx9IX+ByUTyHzvo8yqYKKpb+s5uifGLc0K2q2d29LbJY/OAnUt
 C+IGwkVrhEaRZW1RmVsNdFVepPXj0iE0B4YYkxnUELNUP3Z0xl7OftpghW8bv6O065tN
 aGGKe+69KCNtqi6A9kNOrOAnTMpmTnClu9Fz1ztQUulzjjGzf6Q1/u8GkkQU1MfL6TuY
 BUIwg1Y8QLETyCeSMHagJuWfOHtRK1Kku9g+DkbCdwY+o7w7moI7mMIHVWMrraaSKne0
 gHBxcTUyIkP8JxDbvKvrLAzBwsJIZ3oOpeMNE+OnuUw1zkHkm/4yw9hFxf2wBHq20O30
 8TDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEjgydy3NH6oUjaLt5kW3kwNS1s4TfcYxoewalq6XYv8mPQDAdJqnHMvnwZcYRJe57C/tamS7oq5Ms=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/JsuHU7jX1Bex1QeQiOuNdHwOtP5jUjS8V8GPM7ein8j910iK1
 eFCEn8OMVxjMQzkegmYbaEjp83ctR7xoMotMzQ9/UiEi1rehtjkxdItajKLatfs8TlbuvYWTIof
 eg6Wd9vKRnV9HnxVJgwq/akk5nu0OVwg=
X-Gm-Gg: AZFdTZeO3t/HKxXOvmRk0sBkGVlxFazDCyLTy35cuBKbspnKPW4Z2J5i4pPwaObq0zt
 4+gb8OQXdWHX7NsNQAqQH0rSQbf5/i6gryJo7yGE6wFGJpZ7JgiwDy24KzITplY6m79uYNt0mdd
 Lk2JfUuC1WMJNgI+VI48KHL2UpXBN0ZlGbK2QOc28qpgXkZQ13QVHRzHaHwv1aZhEQ8xaBHabmP
 GVgkllUkFVZAmSMEZbvbGEJIFqjrhuQZ5zFpVDnj9pozTH59l/4JjyqZSzmLc10WajFH66bqhXe
 wGrz0tuU+KV5X0BPGNs9yp7djR1g9l1T7sL79nDECZSAL8T+NWEvAkrkPvhGOMPnon86a4wfel0
 5aqIcagznn1lbqlRhoknU3sdtkAJQNxlADFU0KJlZ43GygumdlJ9MoOg3117C7F21HEfyolnpbQ
 su5d8Q7Nwvqj8/bvCNjnghJVHKovxuYyZxCdg6NUsVBYpW
X-Received: by 2002:a05:6808:4fc7:b0:4c0:c8ee:adb0 with SMTP id
 5614622812f47-57a035c3666mr52300161b6e.0.1796057232577; Mon, 30 Nov 2026
 08:47:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <321392d0d9dba36777ec771663c677509fb49c15.1795702369.git.barant@fastmail.com>
In-Reply-To: <321392d0d9dba36777ec771663c677509fb49c15.1795702369.git.barant@fastmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:47:00 -0500
X-Gm-Features: Aa3M54oa3a3sf3SPWsEtSQEbgX-u1FNHKbP-62J17NhXny1ezpJNLjjyamEts_M
Message-ID: <CADnq5_NADsBWeyj17_C=cNjD1pUdDhFEdXcmUs3ecqv92WuyYA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: Use str_enable_disable() helper
To: Baran Tuna <barant@fastmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 3:41=E2=80=AFAM Baran Tuna <barant@fastmail.com> wr=
ote:
>
> Replace the open-coded enable ? "enable" : "disable" ternary with
> the str_enable_disable() helper from <linux/string_choices.h>.

I personally find these helpers to make the code less clear and they
still take just about as much space to type out.

Alex

>
> Found by scripts/coccinelle/api/string_choices.cocci.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>
> ---
> Compile-tested only.
>
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 5d1b010bec9b..870b4653314f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -85,6 +85,7 @@
>  #include <linux/firmware.h>
>  #include <linux/component.h>
>  #include <linux/sort.h>
> +#include <linux/string_choices.h>
>
>  #include <drm/drm_privacy_screen_consumer.h>
>  #include <drm/display/drm_dp_mst_helper.h>
> @@ -1468,7 +1469,7 @@ STATIC_IFN_KUNIT void dm_gpureset_toggle_interrupts=
(struct amdgpu_device *adev,
>                         rc =3D amdgpu_dm_irq_set(adev, irq_source, enable=
) ? 0 : -EBUSY;
>                         if (rc)
>                                 drm_warn(adev_to_drm(adev), "Failed to %s=
 pflip interrupts\n",
> -                                        enable ? "enable" : "disable");
> +                                        str_enable_disable(enable));
>
>                         if (dc_supports_vrr(adev->dm.dc->ctx->dce_version=
)) {
>                                 if (enable) {
>
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> --
> 2.53.0
>
