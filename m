Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FC7606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adkjMJng
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEAAF10E16F;
	Sun, 20 Dec 2026 14:33:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66EF610E0EF;
 Sun, 20 Dec 2026 14:33:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 20C17405DA;
 Sun, 20 Dec 2026 14:33:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCC61F000D9;
 Sun, 20 Dec 2026 14:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797777217;
 bh=jk+MPutyhbAzozA9ryHNTeD7HH2sXQ4Mi7yk6y+nfRg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=adkjMJngyM5RnCEagrEZNBZI5SPU0V7goetUGh1NPuZHpsfraP3a2/3Bb/oh6Rnw6
 xLB1KB++TCjl9Wx+J4xluGOAKdRwPRf7GOuQUnZh1lBhFqCE1EEO7k/jHSawWUzLa9
 ZALC2DudZ+aucyxypNSl/0eocNkNhPW9B00UQCToqqR+BRPnKXrIDh/FM4WxtbWrm3
 oZmbTzSmEEmw5w6GxLjsJyqODEwYwkZeyBZTlQRpBDoA/Kq+JbRTAlEmwgmZHCCFCi
 X8bj2EruauehByNILIJIwnFGDDL9hPo/SaLuutTYTzC4yPVEf3x7Yrthj7iTMf9viL
 BCUu7MAxu77kg==
Message-ID: <sashiko-outbox-280430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/gvt: Hold gvt->sched_lock in
 intel_vgpu_queue_workload()
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261220142229.4193422-1-runyu.xiao@seu.edu.cn>
References: <20261220142229.4193422-1-runyu.xiao@seu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:33:36 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/gvt: commit message overstates gvt->sched_lock coverage
--

commit 4c0c6f9843b265decd89b34fee89096cdcc08e35
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

drm/i915/gvt: Hold gvt->sched_lock in intel_vgpu_queue_workload()

This commit acquires gvt->sched_lock across list_add_tail() and
intel_gvt_request_service() in intel_vgpu_queue_workload() and removes
the unused intel_gvt_kick_schedule() wrapper.

> All other operations on workload_q_head(vgpu, engine) (including
> pick_next_workload(), complete_current_workload(), and
> vgpu_has_pending_workload()) hold gvt->sched_lock.

[Severity: Low]
Is this statement accurate about all other operations on
workload_q_head(vgpu, engine)?

intel_vgpu_create_workload() traverses workload_q_head(vgpu, engine) and
checks list_empty() while holding only vgpu->vgpu_lock.

intel_vgpu_clean_workloads() also deletes and destroys entries from
workload_q_head without acquiring gvt->sched_lock; its callers
intel_vgpu_reset_submission() and intel_gvt_release_vgpu() hold only
vgpu->vgpu_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220142229.4193=
422-1-runyu.xiao@seu.edu.cn?part=3D1
