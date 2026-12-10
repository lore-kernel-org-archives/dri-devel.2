Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFCF606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpWaAyKN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB54C10E542;
	Thu, 10 Dec 2026 19:45:42 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6318010E542
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:45:37 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-387486ad5abso210830eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 11:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931937; cv=none;
 d=google.com; s=arc-20260327;
 b=kF05QVFi0eJw6TLL7b/OxrtbA/6wzw6xZ+o3RDQjXiw2JWo2azli4OIy+yFFzsy/C1
 J2Pys+KqnkhNHn18IlqUQH1jHEsAfZDnjel+xxBhkuPWR6DGdSidMpHoOXmXDUi1jJ9O
 rkkSzJGhGBbwqrx64ifqHDeFt+i2e8BoyrI5bC24kjU0OXqXh5Jmawr8FKctgZS32McG
 0yW4CjC1j/kFgB/5W2NmV5sihWV195pKgF0ZSi36GUJFX/1G5j/xoYs3lBRrLyLUd5dK
 SIsfyz8ve+aDVazLTs++R2ggUd6lOvn+8Ww0v9iGDA/eiO+OwRyaJXuMqAqD7B7wU+0X
 Sdxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
 fh=pjdK9NVQiGJj/QzY/qp7WS8gmnejLoFCOo7eXPMHFUk=;
 b=fT5lhNjkdR6tRn6/T5hM5Mm5yPzXFKb9IeSXeSVFUap6wwVKsqX1fU9NwDrJQL6jbB
 kdkmXct0W1DbZbFVbJ1/fVRa9el1OvvXSMon438KVUZBWoTJCq8fowfvzSs2V62eoGTt
 yB++tkjlkDhtk6hLxP7ELQzguVtiIhX3DrpiabGf6B7rBo9TJLXFwpSQ039LmoDmTRfp
 zCOUSGGqk3/HYRpcFfuVVe/F3iNI8ppTzUMIIV9yvlj/zWtHaZkNoqn9XKqT/7oArDCl
 GhSHkV3wt0f3sQkkmYa9owu5SOEisBUSik+7JZO8ldKmgxzcJbA2QIa2LdfMGU2A1en4
 5q/g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796931937; x=1797536737; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
 b=BpWaAyKNrtRd0DCPL/oMzDQ774wubNJsgl428ELWOXLhnhN3xY+Ebyx0QsjRpqKN39
 X5M1CPJ7BJdttLvOc21RkBrcMNKCGN+5bC7Yq3rnydYFsCDUMgsegJsm/+K2TDPrXwpt
 1ViLWTYACYfBHaQnIU/7tqnsLfp4i59KgK7RwIJf4IwzjeuiTzMr4BTRKPM/6xYdH7Yn
 MkAUkOznSIdpq1PpNM/Ov/bE5vNPhaIsy03nr3UCq4JO6fnq9OaUjWaZAF24cvQozukb
 pCgflgsmN+dYb8VsLvXXGv+B3zU1wDw/OKRTJWv63ezGM5/O6WzmPM6/TzPY+u7QzIaf
 8HuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796931937; x=1797536737;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
 b=Q4yeq2d2/tgc+YFGFpyb7G3kzsvsSkG3XyBKatAA73JE5VknjW4ABo8+ZFnLT1yS25
 R3XVmWSZBoehZvnwrKpQqE4mAbrfAquEKiNCIiNFvQ971pXMcePpMnhc26KlVsT0okUl
 qRzat2l8UcwwaJM37JFJEG032wq27UDbIcJe/Z1Jc1KKALAoktzP1RIa13ameWeuAbU4
 VAZjGVoJ3TrCxVaHDJ2B1FYGPHQ79yVz+L1zTGeHjnnpHQhP2lmrmkuDldfr5Lb3l4KO
 fC14tvvinIHtmrLSbbqk+Vz/oWZhFc0v0gyuQln9rNQmTJm8tn1JLgfMyqkgTdJ5u24f
 cIgw==
X-Forwarded-Encrypted: i=1;
 AL+hErFcUq0bIpp6I1IRA3IuaIZupqcjY17ygbwqeYg0HY38wKigCNQvcYJojJv/xWzd63v1KEst31LCoT8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGg3M3bxW//ifvdf0DkzipU0WR9kafLLZpTS/Q9YHqVTQiCxXU
 GO/IeaaQf58N4cjMFNsOcKnocSP0DoVtVQyQdyQCi+GWQurHIjvWsrFIlB/Awn9pCL0PTTwzeU6
 lUzYK9THp9XITE3jHZ181T5tvuKAA8gw=
X-Gm-Gg: AZFdTZdXiAgKmJ3vkbajodICz3yWWF8oaQ7yoDVVrnxWdbdkpz59nMVQyGqjF3j0c6f
 cBBRmTaED/tgmivDwm372RpKzmXHTM4FiW2nxcCZz3gisl6jHFPRsxUL9Sh2xmhQjwsBn3Q5ZFQ
 ayWawrPsWkNH9D6LPs49TIFlDcchSyQsu8ejow0P6JrOMuZSd+hLOibgQkUygEW7QNkFijwXa+s
 jl70wJS7g70dhCwnci6nlsVoFq6pkse54H6bwgPAcRNzYo/ffVS+Gl7+doK2mppE1dAgacD4q2m
 vkdoD8oxsUXEw56ixzPLGEylbLc6tRqwaqSfGEi9eFZhWh1VYH0mFtHl/NoGCesCVKuANpxm/bi
 WCIax6yAvuYRv5En7OwnuPXWP24tr/l/YzxtyvJTonKNu3omHRSotz9UiPvJj4H47MKun5g==
X-Received: by 2002:a05:7300:30cb:b0:376:b957:bfb with SMTP id
 5a478bee46e88-389e3652c26mr160165eec.17.1796931936334; Thu, 10 Dec 2026
 11:45:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
In-Reply-To: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 20:45:24 +0100
X-Gm-Features: Aa3M54pmlEzY9Ozy2XJ1DcfTd5k0au-QpyWDYbu-eU8HJs9burkz7ok9ZLJNAnk
Message-ID: <CAH9NwWcdq0=ra=D13Y9Br4nKSYMi4EENqy5w=LcUVYXkCp5kQw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/etnaviv: hold the core in reset while runtime
 suspended
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 Simon Lenain <simon.lenain@thalesgroup.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Kevin Hilman <khilman@baylibre.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi


>
> The reset is asserted at probe and released once, in etnaviv_gpu_init(),
> and is never asserted again. Runtime suspend only stops the clocks, and the
> power domain may then cut power to the core. On the next runtime resume,
> the domain powers the core up again while the reset is still deasserted.
>
> On the Amlogic A311D NPU, the power domain lifts isolation on a core that
> is out of reset, which locks up the SoC on the first runtime resume after
> a runtime suspend. Toggling the reset again solves the problem.
>
> From an existing comment in the driver, the reset must be deasserted with
> the clock running, so handle it together with the clocks. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Tested-by: Kevin Hilman <khilman@baylibre.com>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
