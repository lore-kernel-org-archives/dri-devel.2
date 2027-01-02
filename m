Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB4C606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGYCU50o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91E6810EC54;
	Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47DE810E20A
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:49:03 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cc758830601so6326091a12.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 20:49:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798865343; cv=none;
 d=google.com; s=arc-20260327;
 b=LpZN+SybMkjSGXljY3E0IvGY3kZiF4algKI2uK4qFHWMPf2H8h7m71O+0MfR21NvxI
 q8NXgjMLc/Rpg6RJv73brn8FQ4UbDAjZYLRxF3en5VlaY3VsBznDXeUgPQ5I6+2orsa7
 RzdrNZ49CQ5ucSqcNKH+P04wvOcZ3+DGBP7VtExoOYBv5qb+1A4mKJXFPIP52P3SVxJd
 Qt3atZqK+4WnauRvOcN0AvPPhXzMsGaeO2iH+w2hSoGlZaiopAeeahv23xDCCjIlaTH9
 EAbq+XeofDLwYLWU0ZUBn5mXFT69+eY9gzbPQbOB91hmF/m5xrmUiVYT+Vj+xzG6ttXJ
 MomA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
 fh=M/EvnHZ9kAy6JJ7tIBT6IGPlcSUqyJgAOp3gjFqGPM0=;
 b=RifsuPrzAYVUVhcefYqq3tDHRftHCgwk0aSwpeNzpvbZKeULnXiOvkQpmGdF4YcDio
 0F4WV/4nq2qh/ConVJ6ORvNpKZS+Ply1y1jpa65DWIrY99bGWWRoC8IigzLONla+oEyt
 +nfeZcZcCChs0RCMr4xx6XGI2slRvJ6RBVsJ7mFFbug3W7Sw2L1rv3HiUP2XhYNsiQd1
 iw38sWpdHcoN+6YqzAw1oPn643UbprxLBT9qgmzI+sXNFt0SBHUe+hfwHLavqu4YmYT+
 /p6oovmMFEA3bZlADsAK7e6YeISynZ7H3OwFSFFkeBeE2/BQfxTn+wYU6FgnnrOiT+Ia
 yEbA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798865343; x=1799470143; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
 b=cGYCU50oBYLMGyAYzMDSIkFivmt2rghzeg20e39Q/rpAQzqg7BrAdeW2dk1ZZeMeLR
 iQbG4b69Mhf0p1nicQd3Qy2vSs+JF7pQgOdASKp6zpgjVu/w5cc0HRl4I/ADFBZjE8Z3
 +N9WfVEttgTpAba0NiMmdpYFe5NBN7eF5kxjeUSlEYcpGLxShmqQmU/OT6HiSKJ5DFJV
 9GsGfdGDHhT4pd0RPGgAvDAMtNr2299qQoxVqEwQhdOqOkbvh+cj71i3zKrutCLN9szL
 hKg69Fs9dvqWbL/+Tut3ZGCz2kphtjQfsc+S2td3HWlqmKZRIlxFVYdsfUjb6rxzkAOi
 /rHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798865343; x=1799470143;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
 b=pg2lxqC3L9MHFl9VV1Fx99QSrTvasqMJ7mc75h+SuBIknVHUf0vUuCD8wupcbOBqHT
 nfGj7b77ufssFyIAHMsowIaPn4I6Q0z6TbBZWaCv5zKy8GSEXWZrwg9aPdmgwA25ga0P
 /HEs7wSFS5Io38o+qt/LlkYQ2P24poHFRWfW9FOBsw8QdfPNRtyxeUqPmIenyNdTkXat
 PQm+r2x1ej7/1TTepMP5sKSucIlei12AuYj7vNPgeeu0A6iRbLKl2CUIyH6HXPwHuzXD
 LdVyIkB5DSEb2PN5UYWBCbu8uUiMHF0QfgMf80xKXPZI8Jf3X8AoJT3wmoD4jznzYF1J
 8zSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFIyiUwgsEysRELOH7gi90qgihOiabo9UFC8XIDoQrok0Nbb2h2dzr3fvIOHblLlFwdzjE66JYlBNo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpFR77J3wC1tHeOuaWkj6p+SElwgcu0DMC7S99qnUeFUqpHUl7
 XATOLWamnzo5CoO5C8L96bj80aeCDiqHcm+GeAdx/PvJVgmJNb3chbwLIf/pjPVDbgKDbiBZAWy
 1M0MV+btALjrvt/swNn6r821rGDAbhyY=
X-Gm-Gg: AZFdTZcYTfaOPV2gIMmBDNhccIVlSB+fSwcRfIp7rsKe4Ji1rEVFOsC7c96KbEuMdVl
 JYlpj047JsgNJMkorTEIw1g6NQnKXqN3/Q3ZRXylQvYyN31P0I+EplTHaWqeuuOxxtgzARI5+eV
 pMKou7TcLZf4XcpIoDdefeHRs4SdJeD/6Da8mCGCH7xdBvYKrZgF9T07mkOjhrLMsN0W6KurIhX
 MuV97Ax2IHrONMVjyUrgogHV6xSiNQlC9QrzuwdgW2qspj2G0k3tHQ9eeGpLx6zeil+Y5rsN+Tn
 rkCbT/mVLnx2ma9f4GJCHQvjh/kfkGZAO+cSAV/lYdR28vk2bGQWD2isEg4aMQDF8CXLFIhL6sM
 XlvXCB6I0GlTYBmztbCBYoQY3n2aHvqki56LdqzxG0BgdX2kwzQSH4INx+lg=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:7d36:bade with SMTP id
 98e67ed59e1d1-3bbbaf8d676mr26554721a91.2.1798865342557; Fri, 01 Jan 2027
 20:49:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 23:49:00 -0500
In-Reply-To: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
References: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Fri, 1 Jan 2027 23:49:00 -0500
X-Gm-Features: Aa3M54p26yfDP9KQmCjbVhp08SsCFgoot7WHCXtYjbiH1X93zwSxW80YyMwAeEk
Message-ID: <CAHh78mi4k+A15juCysC49BR9OrqDOjjk+u96QRaxzJCxAe-Fuw@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com,
 sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up after live-testing 80 ms on Motorola Moto X4 (SDM630 / Adreno
508, Linux 7.4, Mesa 24.2.8):

- GBM/EGL/GLES2 stress test across 141 forced suspended->active GX/CP
  power-collapse cycles (including 100/100 cycles at 115 ms idle gaps):
  320/320 pixel checks passed, ~3.4 ms wake overhead (9.6 ms median vs
  6.2 ms active), zero hangs or dmesg errors.
- GStreamer GL (60 frames 720p) and interactive Phosh/Wayland usage
  with idle/wake cycling: smooth, zero GPU/SMMU/DRM errors in dmesg.

Tested-by: Edward Jessen <edwardjessen@gmail.com>
