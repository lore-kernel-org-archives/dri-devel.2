Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBE9606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R5R+h8GQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9358410E177;
	Sat,  2 Jan 2027 10:50:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F29C610E95E
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 02:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=CaSlFV9LO6aM+Onsk6o7j6A4sZbHGhO22iMm7oW4a/E=;
 b=R5R+h8GQnuD68NxAqfqXrF7nFZyWMQLdOzVN0tN0hQOSZY344zelyvPiDzv8MQ
 UKMvWKspOXfKjz+TP9ShLelTHWSzB15OmnL0ZdjLauiySJtEl6aoTEeVWHHEigep
 kTql5jLg0vBM7ZpTvP7tm3NRZK3mJZ+J+N/D7c6MrwYCY=
From: Hao Liu <15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] accel/qaic: record BO metadata only after prepare succeeds
Date: Fri, 01 Jan 2027 02:17:44 +0000
Message-ID: <bdb02c2a79d2411898b6468a02ab6954.v2.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3v8_JDDdrIiLYSQ--.52394S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFWxGw1rKr45WF1DGr18Grg_yoWkZwb_Wa
 9rC3yxW34UW34a9r1agr1Yvr9ayFZ2qFnYvr4jqFySyr95Zr909rykXa9xJas3Xr1xXw13
 Cay3Zw4ayF18ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1W8BUUUUUU==
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5Qze1ms3DMx9cwAA3z
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If qaic_prepare_bo() fails, it still records the BO direction, DBC, and
slice count. The attach ioctl returns before setting bo->sliced, so
the metadata does not match the BO state. Consumers reject unsliced
BOs. Record the metadata only after the BO mapping succeeds.

Fixes: 76d42aa951ae ("accel/qaic: Update BO metadata in a central location")
Signed-off-by: Hao Liu <15515732093@163.com>
---
v2: Fix mail format only; no code changes.
 drivers/accel/qaic/qaic_data.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..f36af9e 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -927,9 +927,11 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 		ret = qaic_prepare_import_bo(bo, hdr);
 	else
 		ret = qaic_prepare_export_bo(qdev, bo, hdr);
-	bo->dir = hdr->dir;
-	bo->dbc = &qdev->dbc[hdr->dbc_id];
-	bo->nr_slice = hdr->count;
+	if (!ret) {
+		bo->dir = hdr->dir;
+		bo->dbc = &qdev->dbc[hdr->dbc_id];
+		bo->nr_slice = hdr->count;
+	}
 
 	return ret;
 }
-- 
2.39.2

