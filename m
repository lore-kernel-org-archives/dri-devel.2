Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46987606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqPdmsEO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2109112749;
	Wed, 16 Dec 2026 10:44:11 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFC8F112749
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:44:04 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-387504e3f72so172010eec.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797417844; x=1798022644; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
 b=QqPdmsEOnJrFjQKAcLCNDcJ5p7AVcm1JL8PGiyqCNB5QBRr5OLwZCZjlE9rRXWnJz6
 JwhK4Iy8EO41UcZU9cEWoYPjdswZW4LHrX7l589ZYLFGj2vYAiZo51kKjKGiGpOpog4V
 I6WiUqVx1mhgQ3bckXE8Ez4ZC9VVgPSffSa0XQRYz+J4ZA0Pl/FVJBMyKKjj/mFSfQaD
 NyJ1zBHQ5pBdJRMEirAxE22XO3LX0UepYrB6bie+tCzBqYq/UUQn1KJwNRnEqARqq8r4
 UwMK/t3RpUBKqKpLFfEWyYkcgCbFJ+68LARseJQ3CJshrwOvw9IT39y3G/7uLfpbD0+O
 8+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417844; x=1798022644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
 b=1H7IIWT7Ilm1Z3Xju2+cFrNKcTUDPqDHqdtznQ3LyxsLXzdumz23N9CMohZ1I7ICeT
 cut0+8X/C1n3u0G3Kea6lZOrp+GrHKXopYi4hBepr1Lu0XOTDrc5VRf81jXBYDUDq9le
 FTaswQHWZr3NJfZGgNcfdY7Din/qAQZ7RdspDYXLqLVUIS7oLfrwaxEYe0HsoKbAFOir
 TIYLMGhyVE3Tihpx8+BF5xUNOA0zCuEVr0UI2VPykWYkd7EpAHKymeHsp6XiTGEdt46o
 9jF9EnpuToGEsNTvL3FUsAfYnf7dyTbMX3cZIByFBhe9fSVL8dpt7Iu30rSY18/iUB2b
 kYrQ==
X-Gm-Message-State: AB4q+uF2WgNgDWuOxcMRSl0vOz7NSfgxpZPm+TE+TZFCvKx3G6LoC5HD
 23akeolZyCPNgc3Gq8dWUE2pZiYx1SUTcXR3wcoOcqiDV2rEzuhKUHNZ
X-Gm-Gg: AZFdTZdRMfvk9x4s38RhzGsGpDv9UISfhG39rjN2G0vQVEBYlMfOLjNlFw050FCPNKq
 1f5cBEdevL3S3IMMMzY/rg9pYKWjxjMU0EHQF0KslfGj6/fmgnoJB4emC7+CiYMrKH8ozkXAyKA
 yjC7n0kwvMH86ZgTeJssspzaacGFTeJYhR0RirKmFnKFRz7JbdfnCGoH4xeTm4rNuz57vf3EkVE
 A9OoG7u7otur/amwGk4ILpkvIdltCcD1DBwFNTj3W4dlTUsfDJrHXHyjxDwfy2Jd7wHaGfbjGD/
 IoVeYUb5dl8UciF1AOLUxa36yAEKaahpO9zpIiiczuQ81CjMy6KGqBo6HT4Qf8MT3PlGzP/lY+n
 F79oLjv4Oo53yS7kZdijw6qIWsmlzUzq3t+/qDScYI/33SL6EynTKSMkFWFMa8HzMv4ggUpLcBJ
 nO4jEdOwhmVeMplZKrTEDdmIilm8kFBOPFXLBZXhHYukBEATL/6G190E8E++W6+B8jFXvWFJGy7
 puWjriZpZXwrCWfIL3cziJquKRVe8CVOVgf8iCpUkaBaNZswz6pa9F7HmqjThUyX5bXaYuzQ5rC
 QP4rudJarJW2KN/MdSlExb1/eJH6+5yqvwpzACXMYJvHnRDLo3Wt1THCna73SHlmkYKytdAnQKY
 QcMCt4vDaWP55lpaYa/Mqfd0TkyXguPm/HDIp0NMKTFQR6g==
X-Received: by 2002:a05:7023:e56:10b0:1b5:88a5:80a with SMTP id
 a92af1059eb24-1b8569ab75dmr3455376c88.2.1797417843843; 
 Wed, 16 Dec 2026 02:44:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d92absm10117777c88.13.2026.12.16.02.43.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:44:03 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 19:43:55 +0900
Message-ID: <20261216104355.707-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wrote:
> It would be kinda nice to have a singleton "already signaled fence"
> that we could plug in here instead of using NULL as an "already
> signaled" value..

dma_fence_get_stub() returns one: a reference to a static fence that
is already signaled.

If msm_vma_job_free() put the stub in map_fence instead of NULL, the
remap would copy it to prev/next as it does now, and
vm_bind_job_attach_fences() would leave them alone. Only VMAs created
by the job itself would then have a NULL map_fence. The check in
msm_vma_job_run() needs no change, since the stub is signaled.

Thanks,
Jiwoo Kim
