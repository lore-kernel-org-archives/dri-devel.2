Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB3606A690
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzFKN2p8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3850010E775;
	Sat,  5 Dec 2026 06:51:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F0D10E702
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B71C618F8;
 Sat,  5 Dec 2026 06:51:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796453468;
 b=L/hFr4dzeojmIeiB6z1XjC8MtAk54aZae2esrowYz7INgmiowDeLBNBBvNQmxVm/aATS
 I7LGEpNG1igDUGdglk316JZGrkBJzh+mWOHi45iJtTEE4BfLoY0/ahYQeyVNrEg2WHdJn
 wet1ENnKimK8bteZg6zBNkwIUzxrpdODRzYF7I6bh7XfJuzi1vQ6mTB+LPVTwt24IIWld
 EGmeDucZtrKXVrgQM/CXspS/1Fyj665oDwRGzWi3baKEZjHjRXRSnfPWvGnZQnBXBpTE7
 9L1BQnsbsDeMi1M+c57TWMggsy2Is3GN+bngwWli8sTfmBbS1FggbXKNS08ZUcQFqNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796453468;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=5nuARzoPpPv8TSNGfPMIfw4sFIMfsDdN0qi4PJ+yULk=;
 b=s+afBmBcdxr7tPJmkmQT8mNuEKpdnHIUKKZ75+Wiua2NV3TNJE/w4euiX5qgj0W/VvMs
 YSdTswnTTHW8VG3madM0q4oiyuwM1GCSOotTnniJ/NJ1HBZEFcPmwAZGC9nCHhnJYcQwL
 Yt1OpignC/owR6Sqc88ly/dDfbrd19q+lPb/Apipn/vuq/s6sImYVv4Uk3KP/Qn3QRzvQ
 qCN2u0XP+EZhOUXfsdHQfFA0NtuggrgRCE8XYXvK3inZcISjMKsZ+ll1RE1F9UsAELKHf
 xLeluCWmBK8UYNd+P7sbllzolnuUPzChiXkhw6NayApYxyuSWD+kQkSYNjGpE13MDGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A72131F00A07;
 Sat,  5 Dec 2026 06:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796453468;
 bh=5nuARzoPpPv8TSNGfPMIfw4sFIMfsDdN0qi4PJ+yULk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hzFKN2p8NNamCLDFvWUU0A7L9ZyyPo4bSE09Hg0lgjEPjgsOY1TnKJLFkvfMs6cNx
 OzjRSg7DiSZHr+tXWONzJNgCAcAWaiNxhaQZ9wAeWT+MdPeDOep60GNAnawt50RQmq
 Hf7nLlyUspN2CyiJlfN2HSe6Lbf0MMP4ezdZY+jlHIZlUQrwem/bfSV2wGDFLO9m/O
 G8FFnmg7SxcTN1wg8+KvhOcjU0IST10lSOC+w88XDocuQscis7HDpVuTWQnqKt8Yl+
 JeF2RoYxKnYWa3Cz4u+9sNxkgy503NGHLIn7zso4KvW89Nx+sHiLGm0lG3WFr4Ivd9
 r58AqFQ5b4ITw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C08C5501E1;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:10 +0000
Subject: [PATCH v3 6/7] accel/rocket: Free the jobs left at scheduler teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rocket-fixes-v3-6-e5032fa408a3@gmail.com>
References: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
In-Reply-To: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=1482;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=5kZ4MpAmtvWlprM5EFd3rAXkRjAIDGSJpjNTScCiMeg=;
 b=tZFUz4+mKU98a//Kus1phPHbvmB6kFmhhjRVOhbt7T+NTwJoJWvb4YkyxJVv+buZGrP0A4ldt
 47NxxI4knXFBmpB3YIXnvVc+itejiNdnFSe+lF/3LVVViUgYdj3wmsJ
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_sched_fini() frees the jobs still on the pending list only if the
driver has a .cancel_job callback. Rocket has none, so a job pending
when a core is unbound leaks with its BO and VM references.

Add .cancel_job: signal the job's hardware fence with -ECANCELED.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index b44101800f85..53f0751d7a1e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -477,10 +477,21 @@ static void rocket_reset_work(struct work_struct *work)
 	rocket_reset(core, NULL);
 }
 
+static void rocket_job_cancel(struct drm_sched_job *sched_job)
+{
+	struct rocket_job *job = to_rocket_job(sched_job);
+
+	if (job->done_fence && !dma_fence_is_signaled(job->done_fence)) {
+		dma_fence_set_error(job->done_fence, -ECANCELED);
+		dma_fence_signal(job->done_fence);
+	}
+}
+
 static const struct drm_sched_backend_ops rocket_sched_ops = {
 	.run_job = rocket_job_run,
 	.timedout_job = rocket_job_timedout,
-	.free_job = rocket_job_free
+	.free_job = rocket_job_free,
+	.cancel_job = rocket_job_cancel,
 };
 
 static irqreturn_t rocket_job_irq_handler_thread(int irq, void *data)

-- 
2.55.0


