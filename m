Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568D4606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=tc5WyROY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=hNd30dGx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C58F10ECC1;
	Sat,  2 Jan 2027 10:51:56 +0000 (UTC)
X-Greylist: delayed 1066 seconds by postgrey-1.36 at gabe;
 Sat, 02 Jan 2027 03:15:28 UTC
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com
 (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADFFB10E095
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 03:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=fqwqf.xyz; t=1798858659;
 h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=YUh1+RNbGmmgLurep3sa5ZwHL6Dt2BzNd5RvKGgg8Fg=;
 b=tc5WyROYK9oNEjjvRWXHE5tEuy12FfxsBLWkMcjq//nw9QVy40J/qHPH+WuAXx+v
 ee8IwjWbnrsMxzL7fRF74iITJNjeBRd+MapEcNAS3ZT+ufX2jy1wJj4Xd8VccSJ4cvQ
 dUmMVM+nU1j4bf4IVWk5SM3dAEvTiHq96CRbtepw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798858659;
 h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=YUh1+RNbGmmgLurep3sa5ZwHL6Dt2BzNd5RvKGgg8Fg=;
 b=hNd30dGxQYePBkniKAQNHUscf7ehzdP4OXFgKr/KB+iR1W9Om3UZEqW/mtR/K7xm
 assZh+2jwQv0LT3Nq/dWIULvOA3KvDZh8NA9j9jHvW2v6oxvaOEfxPFDp+VCzgyWFAQ
 ZiKHQQTkdAr3uVtTi+GN+4enmZ7v3mdqJmTYAI64=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com, 
 gregkh@linuxfoundation.org, arnd@arndb.de, 
 loic.minier@oss.qualcomm.com, zeshimengxin71453@gmail.com, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] misc: fastrpc: Skip remote heap release when setup fails
Message-ID: <010601a2d454d6bb-e9797d63-08e0-4e5d-aaf0-891fcc62b6fa-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 02:57:39 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.02-23.251.234.51
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_init_reserved_mem() caches the ADSP heap size before mapping
the heap into the remoteproc IOMMU domain or assigning it via SCM.
If that operation fails, the probe error path sees a nonzero size
and tries to undo an operation that never succeeded.

In particular, a failed iommu_map() can lead to an iommu_unmap()
of the same range, even if an existing mapping caused the failure.
On the SCM path the driver tries to assign the region back to HLOS
without having transferred it to the DSP.

Skip heap release on =
initialization failure. Keep it on failure to
create the context banks, =
which happens after heap setup succeeds.

Fixes: 5bdab8e3f765 ("misc: =
fastrpc: map ADSP remote heap into remoteproc IOMMU domain")
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
I tested the probe and =
removal paths in an arm64 KVM guest with
synthetic DT nodes and mocked SCM,=
 IOMMU and registration calls.
Before this change, injecting -EEXIST from =
iommu_map() triggered
an unmap of the full range. Injecting -EINVAL from =
SCM triggered
an assignment back to HLOS. Neither happened after the change=
.
Context bank and device registration failures still released the
heap once after successful setup.

Jialin's CMA v4 [1] caches the heap only=
 after SCM succeeds on a
base without the IOMMU path. Lo=C3=AFc's SSR =
series [2] also splits
the error labels, but still calls =
fastrpc_remote_heap_release()
on setup failure. If [2] lands first, I can =
rebase this fix to
remove that call and the then unused helper.

[1] https://lore.kernel.org/all/20261222-fastrpc-reusable-cma-v4-1-061ab02e=
6c56@gmail.com/
[2] https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-def=
er-v1-4-f8c02fdbc0e1@oss.qualcomm.com/

I used OpenAI Codex to identify the=
 error path, prepare the patch
and commit message, and build and run the =
tests.

 drivers/misc/fastrpc.c | 5 +++--
 1 file changed, 3 insertions(+),=
 2 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc=
.c
index 283521a70e..563bf8baf6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2917,7 +2917,7 @@ static int =
fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
=20
 	err =3D fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_free_data;
+		goto err_release_heap;
=20
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
@@ -2987,8 +2987,9 @@ err_depopulate:
 	fastrpc_channel_ctx_put(data);
 	return err;
=20
-err_free_data:
+err_release_heap:
 	fastrpc_remote_heap_release(data, rpdev);
+err_free_data:
 	kfree(data);
 	return err;
 }
