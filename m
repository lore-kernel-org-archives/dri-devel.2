Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BC7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RahyF9X/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79D39112421;
	Wed, 16 Dec 2026 01:47:20 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB0F4112416
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:47:13 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b3ae17c535so47195c88.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797385633; x=1797990433; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
 b=RahyF9X/8sH5dAiRwcTpAW/H8tD/yk1tGL+vm1kp9Xhs6VATjG+R+XAhihnN0T2GIa
 xQSTqdQtyxFBYaYUCxM5obmf2krZCfSPvetS+UW7Qm2lg8pMoZkqiYYnepD7Ok00z4IK
 aNSSKSTq28q4oaIrLI72038W7Ts59BeLiSQpYQH1f4pKcBiXVBUVZOCwW2KPLOcFosn9
 jFTQNl0k+vaUOHSqT4mFe3Ynx97O9oD8UORNGP/tM0YvFmBzKfz/WtBec59U3bIxkY4e
 k3grnhX5QsVXkerciOc9ci7GmfkVzXxtRQl7w5dUZEO17596K/Np1QopvGw5BfWpM8wC
 AHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797385633; x=1797990433;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
 b=N5z3MXU7wVRoqC5E2Dw7L/biVo0SrZLTXD4eUXo5hjFpHfgb4dBeQLLKMDKNYOAGAx
 WP2J+Jjo/jKDK6f16fym4kaabnEhBNaTSKsYQq9qxYizkcExp8kXINrnvAHvlkl/Czlz
 Nmkio2MA4ERZkXUmI8TOvWUpKdFFKsaeLgSYRHtp7ysebn6nWSinCa39acwznX+C4bao
 6agOFapZbGzt+8sqBcP83LfBxjZ8PcC7HCYPtHGSBwP3iuDpwCPrF2p9IDQFAZ0jdDCa
 JsnYqF8/PPYhBB2fCx+X3VwqO3kVzgQVqtoNqdjlcT+QzU09OMRTfPN9zYDog1tkUgGD
 iRWg==
X-Gm-Message-State: AB4q+uFXUhdXESk4tNKZX6hGwrzQztVAQ+gRlmZuMri02iGw572phYgg
 774o7NgonNuzw63ei8Aaf/i6VZmzBOH4P/nvxr7lTz9PJIm2ayEYxlLB
X-Gm-Gg: AZFdTZdBeGV06SMjVoXohYUmrBKxpZcI8eUiU2oCAhF1Y/36/7/Q78TOBKbu07QOdlU
 N+ym/PPy0tyd3KqL49KjOHU+Itd4fFYkPx1NfA3a54X137isxCLBB2q9OrLvS7E+bFfFoD4i8/O
 sc/3QzmbbleC2WFlmfuH4V22HNAaRznrhEFwwAU0OOcPqBJ/lc/O9bPXg3G0YQ46hojMq7HlcyB
 VKAlVWUAbnI5tG4IXRGfQXwDYxzcIk6bHBOZsykHEEz9KjQZhWKCfhJD4gDFCFfGXNBi8rZx26r
 1z8cSZtL3pe5FdgGNOzwM/G517OvykAGAcWGPX8Q8L2+MN0GP0EDu0j6iUg14orLE1zzqvgQwdI
 2Z2J+APNE2jCt/RHKnXSEwAkvggq/EKl/V8jbg7lJ7QrcWOvqtHbAOpU45aee0zjupR1TYVVSAW
 ZUzqWXX2ejSXON5yRATqKiUI3OMCa0Jc2aESBjcLFI+wGMHgEesNauwXdnA6GnApPbmC6bjR22N
 23qy0L46nmup9hfkp3AuLEfjPTo1gCDBacB2vIVOIE79sq63APh9MxdVlWtgmfc2rHMT0J+TCMy
 sttREWwUYbHfdpEjY8Pa+y2IAiwrKCtLwbRrKy4hRhIl3kN9IOuY2HER9BDqOBDsPa50y17TT7J
 JKhO4yQ9e0pc8Pijdx15petNT
X-Received: by 2002:a05:7023:e58:10b0:1b7:7c8a:233b with SMTP id
 a92af1059eb24-1b855475878mr1990956c88.1.1797385632938; 
 Tue, 15 Dec 2026 17:47:12 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm7452146c88.6.2026.12.15.17.47.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 17:47:12 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 10:47:05 +0900
Message-ID: <20261216014705.759-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use the existing job fence to detect if an unmap on a different queue
> races ahead of a map job.  This way, any failed unmap is legitimately
> a kernel bug.

[...]

> @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
>  		dma_resv_add_fence(obj->resv, job->fence,
>  				   DMA_RESV_USAGE_KERNEL);
>  	}
> +
> +	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> +		/*
> +		 * A VMA created by a remap step splitting an existing VMA
> +		 * will already hold a fence from the original VMA
> +		 */
> +		if (vma->map_fence)
> +			continue;
> +		vma->map_fence = dma_fence_get(job->fence);
> +	}
>  }

The original VMA only holds a fence until the job that created it is
freed, as msm_vma_job_free() clears map_fence then. After that, the
prev/next VMAs of a remap start with a NULL map_fence and get the
remap job's fence here, although that job does not map them: their
pages were mapped by the earlier job.

For example, with V mapped by a job that has since been freed: J1 on
queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
it fails with "out of order unmap!" and the VM is marked unusable. The
same happens when a map on one queue replaces part of V, and the rest
of V is unmapped on another queue.

Maybe prev/next could take over the original VMA's map_fence as it is,
NULL or not, and only get the job's fence when the original VMA was
created by the same job?

This is from reading the code; I haven't reproduced it.

Thanks,
Jiwoo Kim
