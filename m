Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F65606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BztF6tAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2EFB10E00B;
	Fri,  1 Jan 2027 13:57:56 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF9FD10E00B
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 13:57:50 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so11699887c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 05:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798811870; x=1799416670; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F1fEfAz2wN5CP+QN3Q6yXphl7DlJaoczqYKn+5nEcA8=;
 b=BztF6tAXnE/s+jV7/13v98CMyJltBMvfsh+/H17MERjYjSgTyYusDJ2vieaqsjmAIP
 h+CDBeoKsixxygQmbmzmbaxqUXQ75hg1nyGNjy2rXcQbdyDC+ociCc3tsa8LJPihu2wS
 Y2/itD2EcqdAQ+U9AT6yi2sHM+/xyQdU0j/p5ZW0IDndz4hSGPrX+/5arDsbXmE6+oO3
 EMPsZJW+aqzLF5MBg6rTITVxPDVZHEeENYUYy8uMiwxZXhRZ04wG3J0oGBrzJwNf9uLz
 b5vjpwWbYb+d8Xlp1A2QMFhLIOe2C8j4wuSUwNCJ9y4r2A0b2SEonJG+32M5HsAeFY60
 J92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798811870; x=1799416670;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F1fEfAz2wN5CP+QN3Q6yXphl7DlJaoczqYKn+5nEcA8=;
 b=kFz/0eZcQ6KB3lfuqup3BWtSBHXMW5QNK0pDcpVqXkv1gZsifr9HF6rTEP1ExFsHoY
 hC/rg4mO0W0+KGwO0pMHeymion4Cpb4PJ7RvZ/cAKeaL3EDhUPTFCPgMZU7MHjbOrnkw
 YG4m6OPQkbw2NrDxWB69ljTXWO8j9U7SLrQOp29cLoQAKyvhWMtFhOoNA+FcA6Sl+Z0g
 9JtAIX9ptflFoXbf4JeeyVDT169diwr8MqsBpTZQoWuQCMkgcClZGCTfWB0I2RshlhBe
 IeVNVxMa+kyrL1HP70erDyPkJNlHsZsxIzxjzvpvo0hTyqXp0VNuoJl4fxxL87G68P5I
 J0VA==
X-Forwarded-Encrypted: i=1;
 AL+hErFMSkWV0UTYUSJeM1OU6mrrcswdbPnczjbaDEv2Jx5KjJMtKtaWv8KDCWgEF0iGvbXStwTSVlf68FA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVXdKw6pdiVeFAs5QQzg/rly7DjGwwyO8Y9VIUPdNzLrgfy6oJ
 askecAL7ZZ7pw4cZthntvaJbImrdxIOHat1tmv3z6IgL1I2u9gtvoGs=
X-Gm-Gg: AZFdTZf5BYnvfeMBPstSVN7nUtLT3QlKa3I38qNkkgDZAqp9cEtdFsr6ZyunDUzgzTq
 JLxu9yY2T26YtrEqY//d+4LOo83BnjGep6QaqMLl5fc41CTSuQGBQIkHbgst+NbLZvxSAHd1cSb
 eKfnHw7MgRX80roLwm4SnE30DQCPEG60ZtXFZstO5y0r9U0BGyS6qAojaCNKJIXMa+C1XBs25DL
 5ifEk1BecNXX1hzgXogAsYPc7m6Ijyk0imPgyfMdcgFL+4U4UKnYBS+r50SvWDIeOpsYc1BqQ/M
 wELdm1lqkqYfu/9T+P3rguT4SqtHNvM1rX92etilWYnwUXM19DaA5ZiWD9siqY/OcycjqS1rTwb
 VtXWXZiQTnpsQKHwoiJ2yCJDmHo7IJxMa9nq9UiPYX2xYFojyPvEht4Bo1DAZeOzY6OWvZCnDlC
 qDFPnvLRa6DFZo6lpLVDAGA8vcEEXXWhcUcQX1bDgA2XYx8VB/x5/jH8LopO6AQbL17QFefYQec
 dmqhYcVNzrfKI6M1IAHz/HmXJ9U8RItNa/DBO/DNOhmrDVBzC/aPErs5flgOBmCTF1b7sSizKRv
 J8L6OH0GfY1YWAn+2+18cK8mKj0bF54Domcu6eaIAR2Ug7zucF3uH4/acliOQg==
X-Received: by 2002:a05:701a:cb9e:20b0:1b5:4aba:b087 with SMTP id
 a92af1059eb24-1c9b40ebecbmr32271507c88.3.1798811869693; 
 Fri, 01 Jan 2027 05:57:49 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm105372053c88.2.2027.01.01.05.57.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 05:57:49 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 1/2] accel: ethosu: Fix race between job timeout and
 completion
Date: Fri,  1 Jan 2027 20:57:43 +0700
Message-ID: <20270101135744.637440-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294710@kernel.org>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
 <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
 <sashiko-outbox-294710@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 01 Jan 2027 12:40:39 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can ethosu_job_timedout() still race with drm_sched_run_job_work() here
> and cancel the next job?
[...]
> [Severity: High]
> Can enable_irq() here trigger ethosu_job_irq_handler() while NPU clocks
> are gated off?

Both look valid. I'll fix them in v2.
