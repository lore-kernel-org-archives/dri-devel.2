Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8866606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KDfKGjVX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DEC210FB35;
	Tue,  1 Dec 2026 17:23:17 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 799EC10FB3B
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:23:11 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso85346127b3.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 09:23:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145790; cv=none;
 d=google.com; s=arc-20260327;
 b=i8FGU3doBc4SbXDDZ3lElQ2xfqcuc0OH8WRyElPB1wSRsahKZ8sAJivaCGOccga48d
 PiRb80nkwK6z5tVk7EAI0SDNfMQwgMGlw78xmIBEHBSlV/k++N3dg3UiFzOJj86e4c0U
 hdQnUhf7KAgxNIeCdGrWO9FVHdlTBXVgnnCSzjc86PQc76GWp8CF2j9ejFh09a6IUzPx
 lWNGGJAVJ5EA73KeK3SrMEMu8V/Odgcu37YSKAYAyUujZR+0BVjwI19OXYJSLiy1k46B
 5YNkN2CebtWwUpiuhv/NRJJ71JZJ/VQMtpFcvmGRpf3i33x+l1maT72nQxdS3JsELapK
 dXuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=zfgwAPmzVo1u4oSF4QJshUCUO6P51ECXRoRpyKXNPu4=;
 fh=zTlrOSyHREGFv822RK9Ahg7EDXKL+rhd18KiqjDFIvo=;
 b=rFml3iPnKabA/O15j8cnnUqNKjCU1J1eeKWE2NkAljkNvEMWEbcjcmvOLVtn4eh55+
 0FMfJ2mZTAe2PZxefQt0MUhvWoCIoxS1jIm5K070bNMLa3bHR8ePVx3/sRROuKpYeHOT
 F8dle2Wc2HFhe+ND79ykEBFDv4CoJlSVxKqjFG5G/WQfpxj0Kwbr6HtwkXw6jTKB3ePR
 qOGmBzSBooEixb6gp3ALFocQKWoRWn3null8uJ23iCdovAhIXN8xC8w7deTjKVLVd+PT
 ve+kcd+UWJQyBn5yCYYQmYu2GE2NfsmkZPuc2P4IGL3ysjryHWlIUyv7i94RyzyjfcPr
 eWKg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796145790; x=1796750590;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zfgwAPmzVo1u4oSF4QJshUCUO6P51ECXRoRpyKXNPu4=;
 b=KDfKGjVXGGfKRAoABO1y4aBCAnClvW9ZqDacscdc63rfxfSgEfQr26WhTIuopIGKgw
 z6gKmZqjm5b3SVfG4kFRwjtsNF4Xp22liRR86XhhfK8aLX+cD1y1ZhvJEbsY03n5SCxf
 Yjlm9kN+Q8TqU6bt9CUALN2ZckjdPRwy8ctxEibiAmz2NnZ+QGLGWRWDEO/etqXNOxJe
 RdY4O/I+jLQU5kd994o9MRj0iZMLevRRms6Sh0WXgjJ2+74bmoiVz2HT8jydpE4fJMOb
 4kMyQAZfscbzp6i8Q9Z2H/wr4IP6SGt7N1A91ken2IY0NJPb5u6WjffbYMxVZNrGivhQ
 b/bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145790; x=1796750590;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zfgwAPmzVo1u4oSF4QJshUCUO6P51ECXRoRpyKXNPu4=;
 b=QLoKO6I8fMmOtpVPZF0CczxiBeeJr+HKfy7xQWH59UOA/ztkZ2zEQhXyJ7yeV62Wpp
 GKMtHwn4LeT+3boJ51KClx93U6UGVNuIOfsoCRWRGmU6mBNeWLD9o5w61Bm53CWaczlI
 fRMIUqU8eyGet0HqIicePoUXZeldS70fU1+Rr7l1EH4Pw3cAD9ui+hEOwg+QDOinhKsa
 Q7Q/eo+1fGcwhjlEp1sVfRahjf9jbzFt1JG+rF4NXoFtmLp/cwar7bRHGJarXzn+N0xc
 NOjC1XrRmG0t4Z2kil2+Yp1rkFRZW54zFNjbTEmi9HiZ5ILZXpyWPni2WkBNajHtem0M
 U+8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHMvddO4kN5CqnMQnz5znYag4fQkPotfE3atCW00ToGggX5X8jG6/ha+yvqvqxD8R/1n6ageEgZ0I4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9nmloAwwpqMOG3KVsMb5sUbgoXqLRhgf7LqqK6b0B3G8p7klun
 8mJe1NJ8avUePVCyDXKc10lh4HFuvq3hsOY0FMsxpk+3kGywQ50ebboRQE44kFSFbZzRkwsEsKZ
 05MKHUfQb03eAoa5vPGA28Fub41Sa10IuXnD62aw7QA==
X-Gm-Gg: AZFdTZc/HSYfVmsqvNdFubdfb2QaMEFTrXoR2/m1DWvPUMVdl6f9UsjecM0u6DSHBgj
 zg0GrMR5pQXnfcbUxw7Wdbd+qkxe8F+kCzmLWFQUzYX7zMoI+swxEfhj9B2l708C9v+myJXIV1a
 yCvGTdA9vhMUmPltB+aXQQaU7aHIUuUB8E89mMPjAVuH94KWAknAnengwhCGzB+Jd/54qf9crNY
 nLAKpjORC7dJKKU1okl3vEHptC8DklvqtcViys2EFz/R8YbkiwPizmV6KbxG7N4LEl+kPOse6ok
 lfEfBUsODMmkJcpc3t21tjvneNZYJ5Xw0u+/evLgJUJll9ec66gU5Yw/o1byZD0cyQQsJzb2CGl
 LwMAuUhCOE9D+9gTllpmIONdE8cUSU2+XNMxWUYIplcirsiw1VeZ5MIo4f/3bNbYT6o0AHg==
X-Received: by 2002:a05:690e:11cc:b0:67c:1268:ca92 with SMTP id
 956f58d0204a3-67df42c42bamr12874138d50.2.1796145790024; Tue, 01 Dec 2026
 09:23:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-etnaviv-stall-fe-prefetch-v1-1-baead7d1f432@igalia.com>
In-Reply-To: <20261201-etnaviv-stall-fe-prefetch-v1-1-baead7d1f432@igalia.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Tue, 1 Dec 2026 17:22:34 +0000
X-Gm-Features: Aa3M54o8rU3f8S5UhLPfSmyNk8wiZ8OIH-bInuHrnh7pooMQjbwf5ZwGtt6PYgU
Message-ID: <CAPGwodpPRejDMKjk4ecF9CXUvjj63WVq-vHAc+mgfWO+kNDdyw@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Stall the FE prefetch on MMUv2 flush
To: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 14:59, Christian Gmeiner
<christian.gmeiner@gmail.com> wrote:
>
> From: Christian Gmeiner <cgmeiner@igalia.com>
>
> The FE prefetch engine can run ahead of an MMUv2 flush and use stale
> translations. This shows up as a spurious MMU fault. Stall the prefetch
> with the flush, like gckHARDWARE_FlushMMU(..) in galcore.
>
> Fixes: 2e145a224866 ("drm/etnaviv: add flushing logic for MMUv2")
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>

Thanks! This survived an hour of my testing which would have
previously exposed 10+ failures.

Tested-by: Daniel Drake <ddrake@baylibre.com>
