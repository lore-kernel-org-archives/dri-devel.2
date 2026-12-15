Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C5606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQoLf1my
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA9F210EDC7;
	Tue, 15 Dec 2026 21:09:17 +0000 (UTC)
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com
 [209.85.167.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 207F110EDC7
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:09:12 +0000 (UTC)
Received: by mail-oi1-f170.google.com with SMTP id
 5614622812f47-4b2b01478d0so170242b6e.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368951; cv=none;
 d=google.com; s=arc-20260327;
 b=iVMwDmiWcJw4NJYm7Od488P4fA+EEKfOsNlO/WXuQ91i5OlxEOLenrLKVKBVGAPzdw
 NkwBP1UEdoV1EeKvmHurQRZRfum1CWTFdpVr/ODSwzKgRluv7ENHmjD6K6y1+PAP8uuH
 VDl89YR1jjlW+TBtxncCSuBKsRBLT0QBcRuANP4xSIml15d4wpBuP7Vtc8UR9EGO5F8d
 EqigHbwFKmee02cMVdR8t38HkF+MzJYwm8UfDC9ZXgYL7dHxQpxwhj7YGb7tASiL4XuV
 q+Q2LTjBQxK46vgHdOPsxLQPvQTzyUASZeg339imCYFD23vJA6TIYvUlL8IamFo/FDxb
 fT3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 fh=Ma4AqqiqKdgQkh+1bplja7ISsiL9KsnlrsCgSE+DPD0=;
 b=gcpOW1FTVsX6qbw4ajKcDY091MAIMAFElOyyZFXGHELWuKu0ZYE+xcY3HBxz1Fx2D9
 5M7b89Nd1AWmANHQ2c7wa/V+J/EHPqgWtbBu2FjP6Scy8ERg7tyXkH+nXDCVAub/eCuW
 WUzlngIpEslHqXOA6BGlvwoZ5X45NqDph1/pN/BQXNKbHJqpXdM+9dF4zO+82KojHHk/
 5jj5maf1o1+hVf2UfvOU861Mo1xLi9ApYTjSJYmpTcgVRwCeLGKc7VMV1zbN0UAVw+x8
 dXUT1huzX4pdV2mvFaI9ALnONEFqc2gHQ7V409P8TO/aqp0FkC7JYNkArn3u+cq/hCqK
 Llig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797368951; x=1797973751; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 b=uQoLf1myf7otCi8CwpgLmCGFJZMB5dv+X0a6RXjaUwFg6hMjPDSOl/r7ZJruM25n8r
 h1Uvlv/49rvSBGfU+rSYH78bqTOfrdsiqLBrQM4po5dmh77KNWGvYy0uVNnaJKxWt7cd
 eCgBNC9AdX3yiJooPpAhiRLxKY/fuqC/PnoLe+TWyuklkM7CGZ3I6a4hRqyGL/GZrVuZ
 X2tSGdV9sm23tyRlGSuQcMCTgmoYlGFeWtNPbBWK6ZA6up0v3UjnEwgGwrWtVX5sl6O9
 x8pjMIXgAcyKXEegT51UXctQjLer7vwI1twzMZhlaJ7nQEk1XWKLMbehBJPiiIglIlIU
 9mhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368951; x=1797973751;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 b=vTJmLGnGNUNHV38ksUDwDZ9q85AdopoQecbonxl/N/S1zE1s4sAEi7hdknJkGqeMMy
 4R3Gq9v0TUYPeoxEyffmzDMqXFfydVTjbc84bDVH7twEJv4aFi3EGPAOpN6gs0E+AZtL
 qu5YO1Z+BFnWVGM+zf4bnnWlu9BnfwzdwqsO8Oa/k3NbSOj42v/pzyU6VcoeyHiD+eGB
 I51pH6qQbz3CjUWPsJrfcKlEqYquBt8ojanDVZRmXbZm22o9/KFL930AVTGtG4qWkah1
 NTapuHX+ddeJ0PCArhN43gVHr2SEqQfasig804OgkNd53guSUZUHXVjVy8IqwbJtc/A1
 Kx5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHB7+72EqxGLLRFg6C9+zeZn/zl2bYwjVF6/wKD83aQ/1opdX6se9buGjErsd3TGN3ON2TnoaUzOyk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEuVfOK9TBedtl9T9/dh1fZRonUBj7bWc3gam15F0iaAC6cH1u5
 Vh+6q7ZRf5UCLzyJ0EBZMlQPI98iRTgseEfETlghzRJKeCX1U+aKW6aGdTzdwk+WHQY5OnwsHCR
 yscmJ8Xp04iLDIhMcyf6z3f8H+iVj+Nwlbg==
X-Gm-Gg: AZFdTZcKhxlYPY8rpzcLqU77cCoOTlDnMO4LyXpeWXUWVgkzLg7amOwx3WJH30xiyqC
 7nP2AAJBoye1Q3YUOGbvIPBKV9FdX7gCqVnU4M5nLPzo61ivnKkApJAbWaITOnU+Wa9MfW6w5Zm
 rvpcSTPRsgAl/wQ2rrs0UQA18o7VytT8rGOGbvAS1MDb1ljK2hmhNWRtuNEBGVbHJL0kE/sQGpw
 2yrB3dReKrWfZbCzkTpbrW3b/okgUv+HcBOcdOjquTYvl6wR1t54GuCMmqTwoo+NqKWt3EcGxRe
 esTxrQrvv9fymKVK//BXIVOLjzxwbl7vGJO3jfxGnEbkmGI4LMZ0oWYqeahiHgRSx6itTaxWiUH
 DScVlapG0aVT30doraXKp2YQ0LVAusSQbc4buI6glj6yfPFKNjuMHxOzUDRZ2ihnhNQU/Rn6pur
 gjle58Mue4ot2oh/BFGtpuhsADdR4EsOvEIQxs6JZdXfIPwIwdAACz32vstzo=
X-Received: by 2002:a05:6808:871c:b0:57e:b862:3856 with SMTP id
 5614622812f47-581e56aa82emr1141543b6e.3.1797368951139; Tue, 15 Dec 2026
 13:09:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
In-Reply-To: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 16:08:59 -0500
X-Gm-Features: Aa3M54qbVGvNcI47whDoliesXThpLYEHw88Sd-MaGbPq6xbrwj2m80D2utJMCgw
Message-ID: <CADnq5_OezoxugkhANnxtr+Hnx0ytcvZOhA9qyLwp4CmUNgB0Vg@mail.gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: unmap GART dma pages before free
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 michail.tatas@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Thanks!

On Tue, Dec 15, 2026 at 10:23=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Michail Tatas <michail.tatas@gmail.com>
>
> amdgpu_gart_table_ram_alloc() maps the GART dma pages
> and neither the error path nor amdgpu_gart_table_ram_free()
> unmaps those pages before freeing them, which could leave
> the device writing to freed memory.
>
> Fix by unmapping the GART dma pages before freeing them.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> [Suyuan Wang: rebased, added the Fixes tag]
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> v2 was sent on 24 September and has had no reply. I am resending it
> rebased on the GART fix below, with a Fixes tag. Michail is still the
> author.
>
> This applies on top of "drm/amdgpu: Unreserve the GART BO before
> freeing it on bind failure", which Alex has applied. That patch changes
> the code just before the error labels here.
>
> Changes in v3:
> - Rebase on next-20261211 plus the patch above.
> - Add a Fixes tag.
>
> Changes in v2:
> - Fixed a null dereference possibility based on review
>   from sashiko
>
> v2: https://lore.kernel.org/all/arVDZbkfZbzfvKO4@michalis-linux/
> v1: https://lore.kernel.org/all/arKhDFCSoPDNYaxX@michalis-linux/
>
> Compile tested on x86_64 (W=3D1). This code is only used when the GART
> table is in system memory (gmc_v9_0 with real_vram_size =3D=3D 0), and I
> don't have such a system.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..116c646b86a8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -209,6 +209,8 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device =
*adev)
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>  error:
> +       dma_unmap_page(&adev->pdev->dev, dma_addr, adev->gart.table_size,
> +                      DMA_BIDIRECTIONAL);
>         amdgpu_bo_unref(&bo);
>         if (sg) {
>                 sg_free_table(sg);
> @@ -240,6 +242,8 @@ void amdgpu_gart_table_ram_free(struct amdgpu_device =
*adev)
>                 amdgpu_bo_unreserve(adev->gart.bo);
>         }
>         amdgpu_bo_unref(&adev->gart.bo);
> +       dma_unmap_page(&adev->pdev->dev, sg_dma_address(sg->sgl), adev->g=
art.table_size,
> +                      DMA_BIDIRECTIONAL);
>         sg_free_table(sg);
>         kfree(sg);
>         p =3D virt_to_page(adev->gart.ptr);
>
>
>
>
