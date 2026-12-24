Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D172606A32A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/0YPm2v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACD5710EC1F;
	Thu, 24 Dec 2026 18:50:39 +0000 (UTC)
Received: from mail-oa1-f67.google.com (mail-oa1-f67.google.com
 [209.85.160.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F4AC10F36D
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:50:33 +0000 (UTC)
Received: by mail-oa1-f67.google.com with SMTP id
 586e51a60fabf-51ac98da823so2474934fac.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798138232; x=1798743032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
 b=H/0YPm2v9nMxW4/AYinc8yM0drEMU8zR2JvVUPRgOTMTE0u0FEu9UdZVL4Xcv7f1Yz
 x+Yg9iYFO8jNNzpklJvT42Ixsp34ZcUOAG/9Fwt3VxInG6/J2XtCzc44txy0sFk62wpk
 XRoifyCnu0iQxBIwaSKvWjaw+13kyO1IYF0aw9kco+lw/RAg7ZyQvIHcO2FGKPpaW/nU
 hfNnsh4WADhuch7BjkFHjR415I68TebdljfuRjWQijP6tOM2hqjgaZJoQm/DSaKBy1V/
 sIar3VFsEKDDJQvxRM2QYA+oZTLY8eYe8ixgtLmpqvQr6Cd9Nb5t7JE3eut4TmIz5tn5
 A9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798138232; x=1798743032;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
 b=JdiM6Lls+np5RdWpMLYVRfcJidIezUMUpSonIioxTDwSj7U/Wf5/oH0eQ8GkedV7K1
 vD+OTEYrypXEuG9YyLKWa5NCxsBffuzdb+QgrH1Q4qA1zYBCHMt0Uv/1Pa1HLPbxrj2Z
 GMm054oYGGFmYiqgssxkfO1RzvAq+WQo2RC3Wrl0bv/FJJHfV3c43nTGDPT+r17hltQF
 NtDI7J/TV7XXqlVaBMobl1mbiodDQIoW2TiKvmmkKhErwO54zlXalMqn52Pc1eTP2Jqo
 LmwaeXyGH8KYXFstHW8b07zR2sUE42heKVInoPkHdXG9VRe5ras2z8acIod41fJYGeHB
 zGFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGV3AH4wZu5mwlbPTIFrZKxIjHYt1kku3nhy3IR27PvGfMQkyTVie/hLeKp53nRvm2gYGjB4Rese1A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECILCzbzMxAg5J1GS9gI4ZYuHvKLtyuYAkrMWf8fJQGhna4jOo
 Ejji/KoqaGfWZkw0arjrJifXUbNoLRAOGyKbPmEW3FouOxwTNoAabnWm
X-Gm-Gg: AZFdTZcwRQH6y9tjgkWLF/VB7qYn3ZUKggQJzviLXE/c6Cb4LNli5+UJUYfuxo3ggCJ
 QfrRPlDE87AYzFf6dkkmnAmhpf1JX8eAZSsiZprGJJDvhlMYWuIrGk6cbWqD+vOpDoGpVaf0cIG
 YRRbAPzo8lZnzlmDhDJgDBZbSUX9a3PwzHF9+sDer8cfsb8HfDsLgM3vdrdzj4zXU2OqKEpqbw5
 tp7XHwHjI7ktave6UMZXfklsvdR0i/plcL9kB7PNZ6Iur/0FvjjYuc7Mzn9JEG1ZYMzxRZ5GYGA
 DkLzLsxNsNdtkMTeoDk6FUwTDEua9IuO73wQ7R+664nQTX7Cl3KC4NY76Dfcgci/2ctwSOAjYYo
 5b7sMYr8jG+6kSQhUEmfSUhvz3vlIyd1/xDIlMfE8o1sWcnz9BzRBb6NDGWfapG6MjVVx0MFJfe
 7QKNQHgtfSLw0Vct59YT85FnHx1J8NOKJ+g+w958t4sitxSEI6vTi9fQ7Ib13b3cCSyksnAWs5g
 QVqE1hqLHR6B3LqjBO9shXwwnUcKJG8oeN/cwKC8vmlNQOI4I9u0v5jvFIcpcBImjzrqhTNNGqL
 qoqDOCIqmB1E0xNvsVh32ypAwb/XBf4a3jhLvfTrhCoDzjykjFo2/NM2Vt8CGI+qSXMHEP7UUZy
 RLg==
X-Received: by 2002:a05:6871:b2c:b0:514:9348:5343 with SMTP id
 586e51a60fabf-519824a21c3mr6642193fac.27.1798138232559; 
 Thu, 24 Dec 2026 10:50:32 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5220f0d9bc2sm4056818fac.8.2026.12.24.10.50.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 10:50:31 -0800 (PST)
Message-ID: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
Date: Thu, 24 Dec 2026 12:50:28 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: gye976@gmail.com
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com,
 arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com,
 dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, luigi.santivetti@imgtec.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com,
 sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org,
 tzimmermann@suse.de
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gyeyoung,
On Sat, Dec 19, 2026 at 04:36:05PM +0900, Gyeyoung Baek wrote:
 > This series moves allocation to the front and release to the end,
 > leaving only the application itself in the apply stage:

I tested this on a GX6250 (MT8173, Amazon Fire HD 10 2017, META
firmware), with drm-misc-next merged into v7.4-rc7 plus board patches,
and KASAN and lockdep on. I could reproduce the bugs without the
series, and they are all gone with it.

- With a kprobe on the GEM free and on pvr_mmu_flush_exec(), unmapping
   the last user of a BO frees it before the flush, 20 times out of 20.
   Mapping over it frees it with no flush in that call at all. With the
   series the flush comes first every time.
- With failslab on, destroying a VM that has mappings never returns.
   With the series it returns in a few ms, with no warning.
- A map that replaces the last user of a BO gives a "possible recursive
   locking" lockdep report on the reservation lock, because the BO is
   freed under drm_gpuvm_exec_lock(). It is gone with the series.

Four processes doing random overlapping maps and unmaps next to a GL
client, and a KDE Plasma Mobile desktop, ran without any report.

One small thing, VM_UNMAP on a range with no mapping went from about
27 us to 81 us here. That's a debug kernel and one run, so take it as a
hint only, but it matches Sashiko's note about the flush on -ENOENT.

Killing a GL client while it renders still causes GPU resets, with and
without the series. That is a separate bug, and this patch fixes it on
top of yours (no resets in 10 kills):
https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez

I tested this with the help of an LLM.
