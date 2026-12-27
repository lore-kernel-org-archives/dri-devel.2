Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D78606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZ1z+e4G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 048D410E559;
	Sun, 27 Dec 2026 07:43:46 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6111310E547
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:43:39 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso27502485e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798357418; x=1798962218; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=R5nMuWxRdVGkJoe5YoMT16MIP9BJXx6W92sNlw+cJKM=;
 b=DZ1z+e4Gh4cU/QtkTG4kPKCsgEw7SSMy54kwH+Wsg9u2A2VF14+o8I8JlTZcX17nYS
 HRK9f1d/21tpGSHGYMWgznYwbxWk9aOwvgiB7zmSPsDJpzzz1RsEvTPIBQHm0DjRwKc5
 EIbmzqe9NB2YT3zGiVKdU+VpMVKx+MpgcNp4/MWhucChDyjyWh2nbd/Uj20p806m7QgZ
 e+wmRCJcnl72NiRvl2/SpY1menrJTO9I4wXCepxf5FAe9BM1UgXSlYxn0RPFWG2o3+Qr
 syIV1bFbDgKjRWInwt0pbyS5Q4ntZS51C1VEHcYGk5z9AfepWOEUgfwQzjm5qyFUGweC
 mDqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798357418; x=1798962218;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=R5nMuWxRdVGkJoe5YoMT16MIP9BJXx6W92sNlw+cJKM=;
 b=xjI3lLakKSiZy/a7tSu6bzWS9wIkBABdsX6uerUFzoV65SFu01I+DlkPyXtUPSghX8
 Ha2BhZ8nIGNgPRMk3/MgfMp9j7V812zHjGYsNfdrZxOeUtBcwkMsCfE+zCX5EwhG3EVr
 A7rafpSWhYr9A+9VO9367A4lue4CNCXzbZK1HgwjK8FucZFagTFuTp0xF2eTjESTHO0F
 b9iUPXZDk2oqSWk58i3s1K0a0vj5oNxijpGc8Fx9PaIuIRLvGOtuPICZBnSpjuAA/pvd
 fjtrwMrAnOHfZvuWUXhIpZGdWpYMU4JiQgdwJHPswZEsLNwI0mz6qivN8oJ36R+PXCFo
 RE/w==
X-Forwarded-Encrypted: i=1;
 AL+hErEktH0XBw16971PFbHLumMzEs3XV6Lym8NqlNOIG+uFlVYorL5JudczjZoDzg75Rmt5noV47PUXD/Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7ZUHqSJ2nvEZqM/IsxHpIpWo+oGWhKABWwkRWKsw2C3f8bJvq
 C3BGGszLiUO+m2paB/UWGWDftUyB9P+Eeo+72KwidRIVSWIb1yLT1hIQ
X-Gm-Gg: AZFdTZdo+B34FjQ/mi4VGAJgseQECX56ae5OXzzotjMpE4zQ/wT4VTsetKsSNVLWWT3
 fWhysPKWIN7hrcOaTBMTgXOPLQYbjhbPIv/kJzuvHFjRY4eg0M6LiCPeSGPU7f8Udd+6kwcaVsX
 d/eTIfW6XUquqR7DnFTVQQza1cTRUbLzmGo/jwSNMs01qD7ZAATMwKKa8qLrq5GiSfk3NWI36/t
 Dia1pDdvHmvB066isoq7hPOXXmJ/29LaF0lVeAr8FiJ5qp/mCu0WFaEiuGeIH0MKeVsLDpzmORm
 M79dfKcRzsGAqj6Nmn0Trbz86AFnH8P/H2/Yk3KOJrmLDbiYFlOBIBwtO+sVTwaaED5t/IbSbVR
 IU6diuU5ZMW2B+EtwbryFhz+db0EQT6QvQ5fzsH+WRJYLPo2+koyfodB0O+aM0IHuBRxJE+I/Js
 qZEPQhnGA+2vcsCL+kXS+/vuhH7A/1BtBjk9WF8q7t7/+9o/a6j+FJ4jcUqzXcgrnVU0b9YY4rB
 yUdRBMnpX+vyOvSeq7Y7L6Lbw5T/I/tnF+JM00HhP6qkCr85gsEbOwO1j95LBTMjqGblprZANlW
 BD47z5Nl+93+tj3BQt0eCwXraThygqpfJskl9aBUD7tlWRigPbN+
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id
 5b1f17b1804b1-4bdcf8beb35mr263931105e9.10.1798357417501; 
 Sat, 26 Dec 2026 23:43:37 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm445690775e9.5.2026.12.26.23.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:43:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: ssaha2000@gmail.com
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Date: Sun, 27 Dec 2026 08:43:28 +0100
Message-ID: <azDAbCahl-kdjLlL@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:16:29PM -0700, Sidharth Saha via B4 Relay wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> There is one table-driven test per converter signature: packed write,
> u8 read and __le16 read. Each row names its converter, so a new format
> only needs new rows. Expected values are computed by hand. All cases
> pass on drm-misc-next, and the suite builds and passes after each patch.
> 
> An AI assistant (Claude Code) helped prepare v3: converting the v2 test
> values into the new tables, splitting and rebasing the series, fixing
> whitespace, and drafting the commit messages and this cover letter. I
> wrote the test structures and functions.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
> ---
> Changes in v3:
> - Restructure the tests as suggested by Oarora: one table-driven test
>   per converter signature, with the converter in each row and the
>   format in the case name (e.g. "RGB565/red-only").
> - Use KUNIT_ARRAY_PARAM_DESC() instead of per-table description
>   functions.
> - Fold the five patches into three, one per signature.
> - Rebase onto current drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com
> 
> Changes in v2:
> - Rebase onto drm-misc-next now that Matheus's series is merged, and
>   drop the dependency on it.
> - Fix the Signed-off-by address, which was a GitHub noreply address.
> - Patch 1: keep the {} terminator in vkms_format_test_cases[], so
>   patches 1-4 no longer read past the end of the array (Sashiko).
> - Patch 3: drop the duplicate argb_u16_to_RGB565() and
>   argb_u16_to_BGR565() prototypes in vkms_formats.h (Sashiko).
> - Link to v1: https://patch.msgid.link/20261116-rgb565-test-v1-0-27f49c1aa694@gmail.com
> 
> ---
> Sidharth Saha (3):
>       drm/vkms: Add KUnit tests for packed RGB writeback conversions
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversions
>       drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversions
> 
>  drivers/gpu/drm/vkms/tests/vkms_format_test.c | 170 ++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++--
>  drivers/gpu/drm/vkms/vkms_formats.h           |   8 ++
>  3 files changed, 194 insertions(+), 8 deletions(-)
> ---
> base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
> change-id: 20261116-rgb565-test-3d8f9c3c9b3e
> 
> Best regards,
> --  
> Sidharth Saha <ssaha2000@gmail.com>
> 
>

Acked-by: Oarora Etimis <oaroraetimis@gmail.com>
