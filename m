Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C0A606A685
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gkThPKp4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0tog/j9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E43C4112387;
	Tue, 15 Dec 2026 22:40:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6379112386
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:40:41 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGQRB3683821
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=OL+gHQLZXj1GNCXIDdOd3pMSoiGBHeaH2HYgCHIbLyg=; b=gk
 ThPKp4ykfQ3XORxFUfMgbG0IsVGBL3d8nQ1/cOQHkp20RqtaazNM0WSPkVx3BHJ4
 AYTz1PKdyUo5QxVbOOIJdKS7grRWQnki3v6pyu1/hsgkqwKtYgdS0QZYN6bZ7g0r
 vFf2gzj/5bT+P6HizGT3rdZx/6kJV7ZjSg7nbOHJWlwHUf+ZqMnV5ab1Pl0uDO/r
 lnqQWV/5c8BKFfWxVr4Y507t3ucVWHHrxfSww0nZM0ajEcvX9fVDYJ3ZmVj5rw7r
 Sm/yCb5GHylKI6NMfgzv17pS4z6XE6FiyWxNzjpk8qKcIIvGwNOfmToFogze4No+
 cDQcJhm60rgK8LgvoevA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58m99-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:40:40 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-492f39f29c4so1141119fac.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374440; cv=none;
 d=google.com; s=arc-20260327;
 b=RGESH0aBcBwVmDMtiMOpa1kXyjfVBokTCYlAlkMb4zs6CcrkUZhUlguNZTcIpPYedc
 HRKShCASnV+FhxX5y5UJCzSiiIOFrAYsaOK25/RLFibfrVkFaUXrqkf0NRaBStRadiQ9
 flxggcXWsHCUA1KJwr6F3lj08DZ4IDzu5P8Dn+57i7UtwtZ5rRIn1rDdx2AijfwVMOdN
 UADSilfZSeZ5fAN1q1Hi4G6CUjahnJgRnHswEbApBsvVUmlMxRxCXAe7BNTuMERSplCS
 gs9w6As+2YN6FHq6OfiA4W/X4Ovmr/YIc50R3KW8hjIV2VjTMjM54k7PQHsZ326BblGI
 jZWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=OL+gHQLZXj1GNCXIDdOd3pMSoiGBHeaH2HYgCHIbLyg=;
 fh=K2J5spjPQ+VDrTjBjIVUgeY9BOZULtgUnXJM9NpPFig=;
 b=DpLDTIIXbeGgJWosMclXMLwazwaTk457eACErGsGePu6r6DrQsxOMo8NYtxuYxdrGQ
 77e5AgmFjkIVhKBbKmEP+sBY9vHhkTUt5RPbpIDOzJivGDFuA5hUjxbnb1N8615CINFC
 8Y/Plxfr/PGabFEJ/YvSI8vsFdlFk4BIyy3gZ3uRkUYLVe2hSK9Xk09BT0z7ah9OKg3U
 FkdbAJHSRfmq7Bi0tumPVl4iQPgEgmwU/DAOo39+2CmMZxcJYZu8Mf2QIWHtUZaQgbMP
 95YURUnoUfWlMmTEU78ls0vwxTvBqFxBgrAfpUVcVn0vXEpzyvtIUfd0M7as7aB2DN1v
 w/ig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374440; x=1797979240;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OL+gHQLZXj1GNCXIDdOd3pMSoiGBHeaH2HYgCHIbLyg=;
 b=M0tog/j9PDoTM+GueO5DTKD+a8qkMjrF2r65MUFdG6ZMKP81LUWYDM+0WycTtweny8
 r7RSfL2cycrGXH2xwInylGoUniHrB7S04uMwVr84HQbLkkJdc8/IFrontlfY84DPJusq
 +l2TCFCQL7uwpkDjdEtM3NMKLsIwyz/cBPSnNBLGj51drmtXII5512keDkZjD2JuklVO
 1y+z8J+DTXWYjcv6poa8vU7GP+ExPmI8Kz1pw7uVkaibETzar3luPyi2C0yuLKGD4Bhp
 2VDlivT3w/7cehSBAJRxSJcwXcva+gkDrZ+/So4CrJ9PCnAh3PMAB2zmX1XYokO1arxf
 fY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374440; x=1797979240;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OL+gHQLZXj1GNCXIDdOd3pMSoiGBHeaH2HYgCHIbLyg=;
 b=f5xfQnP9zKgzgfqLiLXacOTCXH/VQG+EmeCDvQ104n0n/pHJOBEx8Td5hs4Ag42wth
 q2jfGe2GREUL8OEBSqtg3fNtAKtUrWL4yzRQ+lzfky64epYFss5UcN+pSKEE+6fYezzB
 XonqwVaVbEmR/mNaL+EO3RyFk3MiWbD+5H3F3YlOyYT9fuNvmSIl1jgCi3C3OWqrm6Lp
 axDzWmIWG4n4yp2MOST6WbYqvjIYfNUlfGi9/NXRzHtqD4InfwtsrNWPXRXq4wr975b4
 o3ANOi/GP8OkWROulnuKWtPBDEJzL9HM8xTn34eXjz0xUGnLTRMEukAegSQukyrYA97b
 ehgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEI2KnllI6OI90U5tGgMuAGwNH2ycqLs1jPbe3xDGaQ5iyQXAw+9puelJUsiDCfdR6IgtrpPV/IsiI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFOi4XR7Ae5yUnh0Meo0o9aSfZjhKW6wTnJAlmrJ+SUb0QmXb7n
 d+kt91zlyZbaaqSqOMc2t3+8nl/L+Jaoejbp9m4Fuq3nUJMguEhy1ScoqXAvFGQQeWMYlumjH3L
 5g6vME4MzrdqWhe13q3RR4vwDUEmDW8CotZwLP1SmHLH+Si9qehJIwCWyifotJXV+AyHS/q6XWj
 GrPlcMOVyjkq2yb8oaefQBMRjpGF+vEkDgN0p7LADUmswMiQ==
X-Gm-Gg: AZFdTZcFxz9t49ECgdFfUcSqyGNS2SawP2s5SNyaJoE2ZjvsQAyHfPgDDNBEW0U5e8I
 kAxztFGTzu/MOy8WC5PhzN5wdI6IJL+0yc/MDTXV7TPuDX6vZhssuGBa2cGxjkF2MG3f2Ptq2ic
 bM+kx2c2bt64TcAVMidTlJezuBzx0Sik7OVDGsFdIvZc5tuXOdaXzTKlL9VqSdOdNaYWgQHeAJr
 6mYNND31sNiDRz74Ecg8w==
X-Received: by 2002:a05:6871:5293:b0:4b7:1343:cf37 with SMTP id
 586e51a60fabf-508c217e880mr1019028fac.18.1797374439651; 
 Tue, 15 Dec 2026 14:40:39 -0800 (PST)
X-Received: by 2002:a05:6871:5293:b0:4b7:1343:cf37 with SMTP id
 586e51a60fabf-508c217e880mr1019008fac.18.1797374439130; Tue, 15 Dec 2026
 14:40:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213123131.1149-1-arpe1618@gmail.com>
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:28 -0800
X-Gm-Features: Aa3M54rKKfmrJUef4_CN-vwj08g467HflkISIbsVXEtC0isekSNclRHzQJ163qA
Message-ID: <CACSVV00VtC80p=FEiRHO0M6VhbLqfG5gZ=2+cENziCPsQzwXVA@mail.gmail.com>
Subject: Re: [PATCH v9 0/7] drm/msm: Fix VM_BIND job,
 queue and entity lifetimes
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX9NhkomVaX/JL
 mOD7UbD3KRyufwSP23Z4TK3wb1nnaGjM/lxmP4l2mBe7VZ47kpnjRP6EJO2GsKnCjfJJXygcpQo
 YU8u0LVIvr1QKbvmigAImLJQaTLVlxY=
X-Proofpoint-GUID: NRJASryznD_gEZ_1ECt37i9nhKgC-5B-
X-Proofpoint-ORIG-GUID: NRJASryznD_gEZ_1ECt37i9nhKgC-5B-
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c1e8 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=mwM3H7D6ipvRa5NgCKEA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXwLUeyWXSpBOp
 bJxTorDM+Dh35zZAWx6kaSAcJu1vnlGvPxsQPb5qQZqUYNO2OFzb5qEzO4LlJK8FpoUxzYWgrBO
 1lsa5/N224aIu6B5ZlALY4VH3nOzGaFsbAxXM2FS9y5lpWUmW33trLo3UqJMmircKJcOLD9rFC4
 1e0edC8eGZnZaJZX5qgaU2cdBaA1eawO8oWsolMoqA0itWA1RbgR224I6T1nVvBoPDD16ozLGXR
 s1onCO2Kp2swItbmC1tWsr/nak3fWb0FunhpqyZB5Si6SFEgbBcYHZ3jTruvSp7JyuIrPkG3ev/
 4Ns7CKMbt/OYFwtvqhZuioFF37Hh/NSuEMU/v5t4QHoeG93Xl+Y65ZOK2+ASxYClV2HD8mQ9NBl
 N/EU4FgJeZ4aEmpf/Y+ne4pOdn82z4MeZ312M4C9Mbsut9mVNM5UmApMHDj/bD8fSbMGFVZ9X5o
 cQs2vbIgyG5JW5pLzdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 4:31=E2=80=AFAM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> These fix what happens to VM_BIND jobs, queues and entities when the
> file is closed while jobs are still pending, and make the VM unusable
> when a VM_BIND unmap finds part of its range not mapped, e.g. because
> VM_BIND jobs of different queues ran out of order.
>
> Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
> msm-next and carries the rest.
>
> Patch 1 handles an unmap error like a failed map, and checks and sets
> vm->unusable under mmu_lock, so that the maps of all the jobs that run
> after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
> job that the scheduler kills before it runs apply its queued unmaps
> before it drops its references to the unmapped objects, release its BO
> pins, and mark the VM unusable. Patch 3 rejects VM_BIND maps of
> _NO_SHARE objects of other VMs before the VM is changed, and patch 4
> creates the fence fd only once the job is pushed, so that the ioctl no
> longer fails once vm_bind_job_prepare() has succeeded. Patch 5 keeps
> the objects of queued unmaps pinned until their unmaps are applied, as
> the fence of a killed job no longer keeps them busy by then. Patch 6
> has msm_gem_vm_close() destroy the entities of the VM_BIND queues,
> closed or not, before it tears down their scheduler, as the final put
> of a queue can come after that. Patch 7 has a VM_BIND job take a queue
> reference of its own, so that the ioctl can hold its reference until it
> no longer uses the queue.
>
> Changes in v9:
> - Patch 3 no longer prints op->handle when it rejects a map, as Sashiko
>   pointed out in its review of v8 [7]: op->obj, which shares a union
>   with it, has overwritten it by then.
> - New patch 4, for the first issue in Sashiko's review of v8 patch 4
>   [8]: when userspace asked for a fence fd, msm_ioctl_vm_bind() created
>   it after vm_bind_job_prepare() and drm_sched_job_arm(), and if that
>   failed, which also happens at the system-wide file limit, it freed
>   the armed job without pushing it or applying its queued updates, and
>   left the VM usable. With the pins of patch 5, the objects of the
>   queued unmaps then stayed pinned for good. The fence fd is now created
>   once the job is pushed.
> - Patch 5 (v8 patch 4): only the commit message changed, for patch 4.
>   The second issue in the same review suggests pinning the BOs of the
>   job and the objects of the unmaps under a single gem_lru_mutex
>   section. That would move the pins that vm_bind_job_pin_objects()
>   takes after vm_bind_job_prepare(), which I would rather leave to a
>   separate cleanup. Patch 5 only takes the lock a second time when an
>   unmap of an object was queued.
> - New patch 7: msm_ioctl_vm_bind() handed its queue reference over to
>   the job, and unlocked queue->lock after pushing it. If userspace
>   closed the queue meanwhile, the free of the job could drop the last
>   reference before that. The job now takes a reference of its own. This
>   is older than this series, but patch 4 and the vm->last_fence update
>   from v4 made that window longer.
> - Patches 1, 2 and 6 (v8 patch 5): unchanged.
>
> Changes in v8:
> - New patch 3, for the first issue in Sashiko's review of v7 patch 3
>   [6]: a VM_BIND map of a _NO_SHARE object of another VM, which another
>   file can open through a flink name, only failed in msm_gem_vma_new(),
>   after the VMAs that it replaces had been removed from the VM and their
>   unmaps queued. With the pins of patch 4, each such failed ioctl left
>   the objects of those unmaps pinned for good. Such maps are now
>   rejected before the VM is changed, so the ioctl only fails after
>   queuing unmaps when a memory allocation fails.
> - Patch 4 (v7 patch 3) no longer takes gem_lru_mutex when the job
>   queued no unmap of an object, the second issue in the same review.
> - Patches 1, 2 and 5 (v7 patch 4): unchanged.
>
> Changes in v7:
> - Patch 2 no longer calls msm_gem_vm_unusable() for a killed job, as
>   Sashiko pointed out in its review of v6 [4]: vm_bind_job_apply_ops()
>   already marks the VM unusable under mmu_lock when given an error, and
>   the extra call took mmu_lock again and, with the VM log enabled,
>   dumped the log once per killed job.
> - Patch 3 pins the objects of the queued unmaps in one go under
>   gem_lru_mutex once vm_bind_job_prepare() has returned, while they are
>   still locked, instead of taking gem_lru_mutex for each queued unmap
>   in vm_op_enqueue(), as Sashiko suggested [5].
> - Patches 1 and 4: unchanged.
>
> Changes in v6:
> - New patch 3, for what Sashiko pointed out in its review of v5 patch
>   3 [3]: between the signalling of a killed job's fence and the free of
>   the job, which applies its unmaps, the shrinker could purge or evict
>   the unmapped objects while their pages were still mapped.
> - Patch 4 (v5 patch 3) reworked after the same review. v5 destroyed the
>   entity when userspace closed the queue, so that
>   DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE waited for the jobs of the queue, in a
>   wait that the freezer cannot interrupt, took queue->lock
>   uninterruptibly while msm_ioctl_vm_bind() can hold it across the
>   prealloc throttle, and cancelled the remaining jobs on a fatal signal
>   while the VM was still in use. Now the VM_BIND queues of a VM are on
>   a list, and msm_gem_vm_close() destroys their entities once it has
>   waited for the VM_BIND jobs. Closing a queue behaves as in msm-next
>   again, and the vm_bind_closed flag is gone.
> - Patches 1 and 2: unchanged.
>
> Changes in v5:
> - Rebased on msm-next, which has v4 patches 1 and 5.
> - Patch 1 (v4 patch 2) reworked as Rob suggested [1]: the tracking of
>   whether the map that an unmap undoes has been applied is gone. An
>   unmap error now marks the VM unusable, and vm->unusable is checked
>   and set under mmu_lock, also in msm_gem_vm_unusable(), which Sashiko
>   pointed out in its review of v4 [2]. The ioctl error path is left as
>   it is in msm-next.
> - Patch 2 (v4 patch 3): rebased on patch 1.
> - Patch 3 (v4 patch 4): unchanged.
>
> Not addressed here, and older than this series:
> - With three queues, an unmap can run while its range still holds the
>   pages of an older mapping whose own unmap is queued on the third
>   queue. For example, with R mapped by V0: J1 on queue 1 unmaps V0 and
>   waits for a fence, J2 on queue 2 then maps V2 at R, and J3 on queue 3
>   unmaps V2. If J3, J2 and J1 run in that order, J3 removes the pages
>   of V0 and J2 maps those of V2, both without error, so the pages of V2
>   stay mapped with no VMA until J1 runs, and nothing keeps them busy
>   after J2 has run: the pin that patch 5 takes for the unmap of V2 is
>   released when J3 runs. v4 caught this by tracking whether a map had
>   been applied. Attaching the job fence to the VMA, as Rob mentioned,
>   would let J3 catch it. I can send that as a follow-up if you want it
>   covered.

Ugg, ok.. so we do indeed need to do more than just detect that an
unmap failed.  I kinda want to solve this issue first.  If
detecting/handling unmap errors is not sufficient to protect against a
misbehaving userspace, then instead of handling unmap errors, we
should prevent them.

I was wondering if we could impose a simpler restriction, that any op
which modifies an existing VMA runs on the same queue that created the
mapping in the first place.  Which we could detect up front in the
ioctl.  But it seems like this restriction doesn't work for vulkan.
So back to the fence idea:

  https://lore.kernel.org/all/20261215223743.233144-1-robin.clark@oss.qualc=
omm.com/

(There were a couple other things that I had to fix in the process)

BR,
-R





> - From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
>   queuing an unmap, which with patches 3 and 4 takes a failed memory
>   allocation in vm_bind_job_prepare(), the job is freed without
>   applying it while its VMA is already closed. With patch 5, the object
>   stays pinned along with the
>   reference that the op keeps, so the shrinker no longer frees those
>   pages, but they stay mapped until the VM is destroyed, and the object
>   is leaked. When the ioctl fails after changing job->vm with
>   nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
>   VM stays usable.
> - A signal during the throttle wait in vm_bind_prealloc_count() makes
>   it return before job->prealloc.count is added to
>   prealloc_throttle.in_flight, but freeing the job still subtracts it.
> I can follow up on these separately.
>
> [1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsL=
JBkwkmNA@mail.gmail.com
> [2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
> [3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
> [4] https://lore.kernel.org/r/sashiko-outbox-263917@kernel.org
> [5] https://lore.kernel.org/r/sashiko-outbox-263948@kernel.org
> [6] https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
> [7] https://lore.kernel.org/r/sashiko-outbox-265471@kernel.org
> [8] https://lore.kernel.org/r/sashiko-outbox-265481@kernel.org
>
> v8: https://lore.kernel.org/r/20261212101152.1472-1-arpe1618@gmail.com
> v7: https://lore.kernel.org/r/20261212003423.999-1-arpe1618@gmail.com
> v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
> v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
> v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
> v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
> v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
> v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com
>
> Jiwoo Kim (7):
>   drm/msm: Mark the VM unusable on VM_BIND unmap errors
>   drm/msm: Release the pins and ops of a killed VM_BIND job
>   drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
>   drm/msm: Create the VM_BIND fence fd after pushing the job
>   drm/msm: Keep the objects of queued VM_BIND unmaps pinned
>   drm/msm: Destroy the VM_BIND entities before their scheduler
>   drm/msm: Hold the VM_BIND queue until the end of the ioctl
>
>  drivers/gpu/drm/msm/msm_gem.h         |  12 ++
>  drivers/gpu/drm/msm/msm_gem_vma.c     | 275 ++++++++++++++++++++++----
>  drivers/gpu/drm/msm/msm_gpu.h         |   4 +
>  drivers/gpu/drm/msm/msm_submitqueue.c |  58 +++++-
>  4 files changed, 307 insertions(+), 42 deletions(-)
>
>
> base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
> --
> 2.43.0
>
