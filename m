Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06032606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjwrlyIJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CFF2112556;
	Wed, 16 Dec 2026 08:34:39 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 291A51122C5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:18:31 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386ab9ab619so1984519eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:18:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369510; cv=none;
 d=google.com; s=arc-20260327;
 b=j9r1pNIW8zeaGcHNQwHOfSWqQVkrKO9CRVAjYHCt3HCWj1fNxb8X7clh10QmsKVPwz
 YL9lPFa11oD6ge4c4w+l26dNNlaI6xGppPDK/aRYRk/8XN9blzOZYTPMFMxJys5bnnlT
 YmR0i+vITH0Bxif3N6vDDQ3UaT9Tr3kQsuhF869f1U3otS8djsW26cvPAhDyAMMM6kYV
 4nW3kjkhhpQGgM+y3iq0BJdtNgcYZKfT/6DKsIYZ1V7dRo/deNmwqT6RVqTdhq5hD+p7
 udDYx7WlbYeb1+v4A7y0hynYRE1MxUStpQ6Aj7J1MbBaMiY4C59GiL80rwBP8Sdm3tjp
 PVhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=ErzKV/LMeSh/10l/1U4Vb3WZU2y16epPSTpGexM/b+8=;
 fh=ZY9FZZOL+z+4WIq4E6i1W/8R7FKp3T2vVHgGJH8UDbs=;
 b=T1fyNSMOBZu19Cs+MLPQRHYitVfRsldVuLnqE/3I6dMIehfPFKXZPTU5fC/YfaMlCR
 PrF3didwEyPSJ/UE74/OSa6P04b72jWJqr4MG0xKd1acAWvgFuOB4AWMXxNYoiMzzcK0
 1OQvLwptuQXTv2GDsZobMxCm6UPZQYOY2e7FRfMEIPbsoVbQCgV8gXAuziprPcNy5qfp
 TFQbs4mzxYqzqFN3IxzcGhp0HsyZfced/k+5Xde3b/y/5P4uIes4NVxVBMWfwR+QIZTk
 DLjNs/ewz62Di8Bk9xARSdw6MrjQw+8+yrUvqjjSFhf5umq6taymHWnbRhE4kHv5DRRy
 cEew==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797369510; x=1797974310; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ErzKV/LMeSh/10l/1U4Vb3WZU2y16epPSTpGexM/b+8=;
 b=VjwrlyIJXbMd9AAz4wov0WpvhJy1GUm3B0O8kYBveZwBnGnMtImu18iKmlL025EBLU
 bHJRxR/8qVRXI3cUdA39X7Er4id7sMJZZjz2WT3C5ummZ0IqEKPQvP715WCsoJyURvHc
 o6ZyBefMeig/cAJoYpiQ9ePhpvIMKaCG+rj9KrrUxfofBSsSDgJ5NsIusLN693mOfVy9
 mpkzKRidKAHuZB5BHQ+Zh38m+AvUXkm6mDZ27aYay/Q+ahjl6RFTamAVSE0+cyR5MhWE
 lr76YXPUhuxxae47H62+DTqmvqlj3NF1WO5cOyVgkTQA1AarFeoBdVbev0ZUq7TKkK3j
 hwVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369510; x=1797974310;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ErzKV/LMeSh/10l/1U4Vb3WZU2y16epPSTpGexM/b+8=;
 b=05xzzE5i9L4W5gtkvAJaIRNWgbSyxoYrD6X4gxw62M4R3SIua6Lti3HUgpsNEjbnbe
 Dn3DlZzMRWC1kMB1yXcxobecS5QfzxvfMBN19fNNdV6REu4Rc6WechiQCfMhwE1ePoqV
 5atNO97ClS6jzPsUeC/6GggEZN5XfRvuvvmPc8qXM18bEJMvu5auW7JOHFKJx73DD9uw
 6Z88BWRB5zvaeeAejuqccrNzxpfgpU4wxA2F6QZeRl4N1A3QQFSsLgaga2ob702rW2RK
 vMRATUX3eCzxqoori8SMLxPTkWAYcrMMtGjl1miWO9hQ/hjtfvsVPhF3d8LgW+OtxDmP
 oooA==
X-Gm-Message-State: AB4q+uF0g4oxy+rO685fIiuMfuCRo/iJnDYgtQ1fD9gMIee5ElSrHqOP
 T5O3bsWoSjjbz6H4PpCO8OaKYhSCVWEWvqtg/su9T+GSnfeevi4kLHKci+oxcxJ9FAypgHkqMV3
 9PqzJGsoJHQsGg3h59zOD8OiN1o5KX/LOvLWujsw=
X-Gm-Gg: AZFdTZdSesrXwBZ/8WyiueE6WafX964nsF/c9qWcwuzj4gxFT8EUOYDgZ3dk2w/mU2p
 YEbYvVK58rxdGqFSwzulqia374CEFJXDR8dq7Fvn89b/GZadeI2CNgw1S+mldIia2xsES/bK8IT
 1YrOz1MapG5egqCF70QirrnolfGSNjjMnoZMxvRt1eaOxk3CWFDItPHN9c1yAv2HybryNEQVqJC
 ztZORkYu9/kdmPbG01Pn7yZJ2xrPzCFaT6wQoMgJdqymQY1OmWyqXqOjnG47epL7FIRA/bKd5C/
 wf2LmMrDdmJubpENHVIeQRu9ex/2JaANQFYQERAqs0cpi935SA+msBB+7VJpSIzW9THDE5b2xyV
 k2iR541KqIPvqSdhabzLFSg3GWPh2XKCKUvfSo1M1Rg3z/H5GNeYGqev8QDiDtOu9gKKqfY3gBR
 35XfuSQb9IolfzaoilspZ8zQIx9sFmgXwY7OXN7DluyXT1GVI=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38a54377313mr779373eec.11.1797369510187; Tue, 15 Dec 2026
 13:18:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Martin <martid0311@gmail.com>
Date: Tue, 15 Dec 2026 22:18:18 +0100
X-Gm-Features: Aa3M54o3jSecdlbIz7FBp23CFYYBtreHqf9aQz1PauIShYc49UdgjIExCuo6AFg
Message-ID: <CAMesyg0srGq4cWPPYSYTAMXTV-rBb2NZ2FnrpxiLkkD+_AbZpg@mail.gmail.com>
Subject: Regarding applying "drm/bridge: dw-hdmi-qp: serialize HDMI audio
 callbacks with PHY enable/disable"
To: rmxpzlb@gmail.com
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Hi,

I found your patch to fix a kernel panic caused by HDMI on Rockchip
chips: https://lore.kernel.org/all/20261211085751.123514-1-rmxpzlb@gmail.com/

I have encountered the same crash that your patch fixes. However, I'm
struggling to apply it cleanly. Could you tell me what commit v9 is
meant to apply to?

I tried to manually apply it to 7.4-rc6, it seemed straightforward
enough to apply but I had trouble booting the resulting kernel. So as
a first debugging step I figured I should just try out the exact
version of dw-hdmi-qp.c that you intended the patch to result in,
rather than my frankenstein version I created by manually applying it
to the wrong version. But it seems like there's no way to get the base
commit hash from a patch to a mailing list, so I'm asking here.

I'm not used to using e-mail for this, I was told on IRC to CC the
mailing list but I've probably done everything wrong. Apologies in
advance. And thank you for your work on the kernel.

Regards,
Martin
