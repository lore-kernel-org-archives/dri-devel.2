Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBC9606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6eP8D2t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A98C410E4A3;
	Fri, 18 Dec 2026 13:17:49 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3796C10F166
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:17:43 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c598e3634b5so15098666b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797599860; x=1798204660; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P++xFfjx/pwayHitd9g7qgFeP6s/+Duk7UFCBWJ9tKo=;
 b=A6eP8D2tvaRQaD887opeJRNS+pRtnYzDiQh5vMJU/vQNmDk5s5MOeeqUvmrc0znJb7
 qWr0jKdJ/e5/tJ0kmGJP2CpALW1YC/cS6XZdJvfIPt0nu8R+RCd+vorBH+fWqTrOjcR1
 QLef2K8ZsJ4TD4+NoEc3GGpba9/u/MmPj7WZHd5BuRzsm0wwxlC8jgGQbnTHEGg3gSSS
 Li4XUDO6OO+QX7QnKnd/B8Nnq9Rgp/lcKUC8ccuc4us8GRWj+fMkpTcDeydFulRk5Zvj
 kpIzbM+eJZyqDwlGm0Hpee5zQVnhW2nDDbXoQJJGeaLw9mh1yTCa3kxVeY5YvE1vTh8J
 9yYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599860; x=1798204660;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=P++xFfjx/pwayHitd9g7qgFeP6s/+Duk7UFCBWJ9tKo=;
 b=BA31oMDVB13B3pfoL3H73dWdgM3ot19VI7eiGao/9fqnR4fd1HemhjZ85maVOkpQft
 Xe4XoRwSBzcwHZCJbWd4F1EW91eOoLUt6QdHrdsxdK3SE6r78K93CwpmruJlMmDt5P/8
 qzmXJ/+08R5NLgBTV8Mbt6jXOZXvXqx2H7Vpjn2E8bUjdyFYsLScsdhnwn0SvZkHBrny
 dW2C6Bv3ffhud/v/vq5dlZLCjLwVsGWLMCbsgt0hJdwjB3e20GCPuToMQs/I61WN4AIT
 XKuXmSSaLmQ44SOfYleagZIBnKsaU46fg2qKlVoW0QEqCKYabE2CGRSaq2e+In1dwEim
 9c+A==
X-Gm-Message-State: AB4q+uHcF3BVwIMV5z1JN/s3BUcbE+bTwSTydtUmTIBHPmq+dESjVggL
 sSYeA1TkVDbHUQKbZziaHWBjZrI78ITTy3wA7500pk9zk+ACjr5XptBQ
X-Gm-Gg: AZFdTZd9k/Im4nO+NIC+5MC0d9h/BDuylNZbAWfbsoL1K6xwlHDqj24qGaSbnNJsN1K
 RwtNRQqf4rZ43uviKxEY/tSRXZjAQeQUorITbtgmGN3VOTjfLmmWs3y/a4R/5sJgQAK85eEnRPE
 3iOQ7ywG5kvdKDXuhtWysMFeWIedir3imqwRPznnfDyqUIv22x+wDUHZWQnBJgIRIxo3kVPTW6g
 QeE8iV0BK6+8M2KuPxdytYw121tEKO6+bZjAV9LcR0p/CgkfczQYDuR6k1MTKTy8RMonP1/bNez
 7Uwkd+9RWfJbPXWHbZGtixjSFfmVlOYiG1DCwjVAa1HaKsVUjANfCEUBfxsyw4mU34m7AELXHkT
 w0VJ7KPYFWyZ6pNL4SGhfiGaPEm5bf27k/kAIE9fF1hm2c0GpaokzCFmb9cJrIqnZh0GIoykl+g
 CEpq7sUr2mHeCe/ai2XFJmNfp3dQ2vlmsIEjQor4SzWKLWbuYd++9+K1DNHt9/DXH1OvUvB1gsn
 Gl2N6z4bXUaRDULw1HfzBPChmkvRq9+g2rVMc9ysRa6a1YtkIU4eBm2rhO7lC9L2TFgenzMPLqG
 sMzpEcP59Z46swseVCgta86Ld8lod/bJNybE5GD8MquS+4mYah3biKbSYFawk6yyIPV9J2QwFiD
 ATni4gqE02kIxvHzHfBrNXKI6/Iy0m3UEXGKM5VM4qBGk5Tk=
X-Received: by 2002:a17:906:c14a:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c56a3788a41mr387041666b.43.1797599860142; 
 Fri, 18 Dec 2026 05:17:40 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90741sm265922566b.29.2026.12.18.05.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:17:39 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: dri-devel@lists.freedesktop.org, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [RFC PATCH] drm/sa: Stop reclaiming once the allocation fits
Date: Fri, 18 Dec 2026 18:17:32 +0500
Message-ID: <20261218131736.136636-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <657fd9a3-bcff-421f-a08d-725e09124855@amd.com>
References: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
 <657fd9a3-bcff-421f-a08d-725e09124855@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

Thanks for explaining why you drain the whole run.

> As long as this doesn't result in an improvement without KASAN I'm pretty
> sure that it is a bad idea.

I agree that the KASAN result alone doesn't justify changing the
reclaim policy. I started looking at this after a PipeWire FIFO thread
waited 60.7 ms to run on my debug kernel.

Without KASAN, I still saw a CPU time spike every 1024 direct VA
updates. Across 24576 calls the maximum thread CPU time per call
fell from 2.427 ms to 0.463 ms with the patch. But the median wall
time rose from 11 to 14 us, and the worst wakeup lateness of my
SCHED_OTHER observer didn't improve (3.513 vs 3.567 ms).

I used a single VA worker pinned to one CPU. That leaves your point
about concurrent users of the same SA on different cores untested.
I also haven't established a benefit for an RT thread on a production
kernel.

Would you be open to keeping the full batch and testing whether
dropping the fence references and freeing the detached entries on
the same CPU after releasing wq.lock helps? The list walk and fence
checks would still run under the lock.

-- 
Thanks,
Mikhail
