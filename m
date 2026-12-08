Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3AD606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VJNoARBS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92A8B10FC5C;
	Tue,  8 Dec 2026 15:44:50 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C62E10FA39
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:25:49 +0000 (UTC)
Received: from smtpclient.apple (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7029f6909;
 Tue, 8 Dec 2026 20:25:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/bridge: synopsys: dw-hdmi-qp: set up DDC before the
 shared IRQ
Message-Id: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:25:36 +0800
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, dri-devel@lists.freedesktop.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559dfaba03a1kunm75e8e7f7164973
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUNCVh9IQxkaShgZSUlLQ1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
 ++
DKIM-Signature: a=rsa-sha256;
 b=VJNoARBSW1njeJAcY2b818Aj1rFldpOwyGNy36K3nh9yO3t4GbMnajBfPzGrjC+8GNd0PBv8l0BoWEwDlbAqxCNyUqaem8P7VFdZbH54apw39cQk3R1LeiFepnCg34T87jPhP+Zc+T4An2zHaLaNxx/Wyo7e8z+2cDP41n1zvCQ=;
 c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1; 
 bh=4Vqw2Vdc1kw7GYa/LE1z00lQZMcfUDZJS2zaaOU5EpE=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_hdmi_qp_i2c_adapter() adds the DDC adapter before it stores the
driver data: devm_i2c_add_adapter() is at
drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c:524 and hdmi->i2c =3D i2c =
at
:531 (master 292ac9b693fa).  devm_i2c_add_adapter() registers the
adapter with the i2c core and sysfs before it returns, so a transfer can
reach dw_hdmi_qp_i2c_xfer() while hdmi->i2c is still NULL.  The same
window covers the interrupt path: dw_hdmi_qp_bind() requests
dw_hdmi_qp_main_hardirq() with IRQF_SHARED at :1143 but does not create
the adapter until :1176, and the handler loads hdmi->i2c (:1052) and
stores i2c->stat (:1057) on every interrupt on the shared line.

An i2c transfer in that window runs dw_hdmi_qp_i2c_xfer() with hdmi->i2c
NULL: it loads the pointer (:423) and locks &i2c->lock (:445), a read
through the NULL pointer, and the transfer task dies in the Oops.  Trace
from a v7.3 KASAN test kernel with an unmodified dw_hdmi_qp module built
out of tree; the transfer came from a second CPU while the bind thread
was held for 1.5 s right after i2c_register_adapter() by a kretprobe
test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 00000000000007b0 by task dwqp_trig/79
 CPU: 1 UID: 0 PID: 79 Comm: dwqp_trig Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  dw_hdmi_qp_i2c_xfer+0x1a9/0x9c0 [dw_hdmi_qp]
  __i2c_transfer+0x268/0xcd0
  i2c_transfer+0xcf/0x160
  dwqp_trig_fn+0xf4/0x150 [dwqp_trig]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000007b0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x7b0 is the address of the lock-magic word: &i2c->lock sits at offset
0x758, right after the embedded i2c_adapter (its size is in R12 in the
Oops), and the magic check reads 0x58 bytes into the mutex.  On a kernel
without KASAN the same lock operation faults in __mutex_lock() and the
transfer task is killed by the Oops.

Set hdmi->i2c before the adapter is added and clear it again in the
failure path of devm_i2c_add_adapter().  Create the DDC adapter before
dw_hdmi_qp_bind() requests the shared interrupt, so that neither a
transfer nor the hardirq handler can run against a half-set-up adapter;
the error handling of the moved call is unchanged.

Fixes: 5bd0d8e687bf ("drm/bridge: synopsys: Add DW HDMI QP TX Controller =
support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
dw_hdmi_qp module built out of tree from unmodified v7.3 source (the
test kernel does not build this driver): an i2c transfer to the adapter
from a second CPU while the bind thread was held for 1.5 s right after
i2c_register_adapter() by a kretprobe test module produced the report
above in 3/3 runs.  With this patch applied the same test gave no report
in 1/1 run and the adapter registered normally once the bind continued;
the negative-control module was built from an earlier copy of this patch
whose only difference is two explanatory comments.  checkpatch --strict
is clean.  The bind order is the same on master 292ac9b693fa, where the
patch applies.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c =
b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index cfd1b18c06e6..8242b8096a7c 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -734,14 +734,16 @@ static struct i2c_adapter
=20
 	i2c_set_adapdata(adap, hdmi);
=20
+	hdmi->i2c =3D i2c;
+
 	ret =3D devm_i2c_add_adapter(hdmi->dev, adap);
 	if (ret) {
 		dev_warn(hdmi->dev, "cannot add %s I2C adapter\n", =
adap->name);
+		hdmi->i2c =3D NULL;
 		devm_kfree(hdmi->dev, i2c);
 		return ERR_PTR(ret);
 	}
=20
-	hdmi->i2c =3D i2c;
 	dev_info(hdmi->dev, "registered %s I2C bus driver\n", =
adap->name);
=20
 	return adap;
@@ -1311,6 +1313,11 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct
 	dw_hdmi_qp_init_hw(hdmi);
=20
 	hdmi->main_irq =3D plat_data->main_irq;
+
+	hdmi->bridge.ddc =3D dw_hdmi_qp_i2c_adapter(hdmi);
+	if (IS_ERR(hdmi->bridge.ddc))
+		return ERR_CAST(hdmi->bridge.ddc);
+
 	ret =3D devm_request_threaded_irq(dev, plat_data->main_irq,
 					dw_hdmi_qp_main_hardirq, NULL,
 					IRQF_SHARED, dev_name(dev), =
hdmi);
@@ -1339,10 +1346,6 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct
 	if (plat_data->max_bpc)
 		hdmi->bridge.max_bpc =3D plat_data->max_bpc;
=20
-	hdmi->bridge.ddc =3D dw_hdmi_qp_i2c_adapter(hdmi);
-	if (IS_ERR(hdmi->bridge.ddc))
-		return ERR_CAST(hdmi->bridge.ddc);
-
 	hdmi->bridge.hdmi_audio_max_i2s_playback_channels =3D 8;
 	hdmi->bridge.hdmi_audio_dev =3D dev;
 	hdmi->bridge.hdmi_audio_dai_port =3D 1;

