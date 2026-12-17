Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8F6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYm7SI9w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3B761130DE;
	Thu, 17 Dec 2026 14:22:57 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEF5D1130DC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:22:50 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-3873d290514so132408eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797517370; x=1798122170; darn=lists.freedesktop.org;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WCUKM5xiMy38HsfiHglvtTsJJ5Rd+r24LpT5rH+nsrY=;
 b=BYm7SI9weniriqrfbGouzQq38Nsw3zXZ1Q6dGg0wShug9T7AQ/TOfU06kWofCl9eKq
 JyWe7zea/cRNlAQQslsU8Fljir96QJ8oisG/sz5qPZBhGuyYiExF0aRASEo+HY8iCXM9
 N/zVdcSugF4PQ5MyOLdaAEMGa7GFBtkQXhz0GuW2Yb9oNzkinrnCYQg2D7wEXU+2H7Te
 NyNpDQKxPMRFtVataLZLadwPdMvI99N2Lvr8gJq7E7bIMTexpOMWPzH08mdzbmnGGOn7
 yUSX/Pad6bBMdDFtnfm8637n46822oDQiSy5L2aoW8LPfWXmdnvIG3w2MKoZHfBxid3A
 1NTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797517370; x=1798122170;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WCUKM5xiMy38HsfiHglvtTsJJ5Rd+r24LpT5rH+nsrY=;
 b=GTTHkS/Eszd96eBGldM0av52N0jI2eEvwDqkRrskNztZkbZHYeSYUKlXx+fMyYtOfx
 AsqREQnlA+3W0bI2p1hEPSQEUAlgQGSYP3xr90OboabgFdFgER1uslZ6frw9pkIs6Kz0
 9DPyPBMsM1BIffxBcOhe9BfmQwWdiA6qdLI2pMHm33Qdkj9Cy8BVKZ36XSRaz9u2p/PU
 a50rRVvuZ6b7gJL0p3iKnbrPTVkC2AqF8vxeuQ6ljqiP39CLlDagO4fBIGXanhuLuX+C
 ykANYKAMbwwXWkBRciYvg24uu05GmTDj/B17TYO8RBLnFvhuhmdsGGCnlB3i/CFt0JKg
 EyuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvceY4COdqOiY0kpVpXY5R0E0tUDWpXdPAthuaXDAOgYDYOiCcYVOkSPqXkoQpHNOEAdKbpIlp1OA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTNRugm/RezZrVzygDA6mLh52qip58JnkrYpWAZG+USSGEvOhB
 JkdNhWY4u6CW/4Y2jtKxPYXmulPdMrBVsXICATOpT7daLzIS8v4AkT0h
X-Gm-Gg: AZFdTZceghb24fLxIzmKHCcFM6WosxEVO5rqqrcpRB/ZnIbENtneMbsDIJIFTqxdxXh
 BFBLEVrF4c6bvmwdHpGGwZMeILl3820M3jp5Td9or2B7xD3h5sAml67w+lx9lPzPggAkQfwqwTS
 pYe8X/G/8TwZol0aeq3I48W20HJTFbLYMaLyG6rnL3VIIpRd7Nbt/j/D5M7RQcn2YUJeValqwIg
 AH5zLQtEdGZbp4mmx9I4Wi3uw4PeK80vWrcITLZPYoB7YcfRrJTaeVJSHZpbz4mBb825o8TCCsA
 9F6uy/eZLZS5m6Vl44P3YRhmqotGlgyoDPVl/Amf0NwCDFNSPYzpgpFOtjpqVHeeEI46B6OVRZx
 LZoXE9kZvu/mbiVCYpU98TgLj4qpApO0tdv8o/MnbNp+IJaOtGzQDJEU9VUAV0/Sba8q6TE1pSn
 VqoHMdNMyWXIu8P8ax8igC33ZRkoIF1gl/dVH9dNQK9ewn4GZDMo0oN813NTwPgzC1Tg+JSjnEq
 jAqo6DspxndnEM+o3Np03avK/eswrUGbhbDnJrWsl+4K6SW0mJsin2k7vqOp1GHgcXv76TT
X-Received: by 2002:a05:701b:45:10b0:1bb:a6af:5c69 with SMTP id
 a92af1059eb24-1bc0a6fbd26mr2612597c88.1.1797517369957; 
 Thu, 17 Dec 2026 06:22:49 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d92absm18274196c88.13.2026.12.17.06.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:22:49 -0800 (PST)
Message-ID: <6b23f039.7ca5652b.3363d6.cc4e@mx.google.com>
Date: Thu, 17 Dec 2026 06:22:49 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] drm/amdgpu: split eviction fence allocation and
 installation
In-Reply-To: <fbda975b-815b-40b4-a4fb-b20dfdc7631e@amd.com>
References: <20261217104745.583789-1-wirsbf@gmail.com>
 <20261217104745.583789-2-wirsbf@gmail.com>
 <fbda975b-815b-40b4-a4fb-b20dfdc7631e@amd.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Christian,

Thanks for the review and for clarifying the current status of userptr
support on userqueues.

I've dropped this v2 series (including the READ_ONCE/WRITE_ONCE changes
and the amdgpu_ttm sequence tracking) and sent the RCU update fix in
amdgpu_evf_mgr_rearm() as a standalone patch:

  [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
  Message-ID: <20261217141613.806602-1-wirsbf@gmail.com>

Regards,
Li Sheng
