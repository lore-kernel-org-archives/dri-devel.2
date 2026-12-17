Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6B8606BB9B
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k/ii7okk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt7fXP4T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FC7F11332B;
	Thu, 17 Dec 2026 18:49:47 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2F8211332D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:28 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8lh1674031
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dxGQRDk8pOm
 zqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=; b=k/ii7okkmpR1lOJZ+CFzySbKfwN
 OQExxiyWXIC/qPjaqjP7UNAQ+82GJmlTkv1Ix+hJTeRhXd8rtuEpwFOC/zF0gKrY
 1Z5n1IBwXyyRmXrJaYUvHIdhKWzBmPNXVX5ox8mOU5JJf6A4pP87EW6TBcKgfZbp
 faS4clkiSU+zhqIfKPdQLl7o+0v7owmmYLiFdWA5TPeJ40W0ylhww2v4ciP8nUY5
 vbBihe3+Gr8kHLa9RzORLoNUs1GUPvjNb0yQXAIZfhJNxjCemWc6dNsAutrAT2vn
 bf3bsv11J5ikMyFl70qukMOcban/PFTvDaiZHZZxb8BJ8KR7eqoiXb/2OAw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdcea6u6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f3fd180b58so16332875ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797533367; x=1798138167;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dxGQRDk8pOmzqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=;
 b=Jt7fXP4TFaHKz1RUpSnH6CkrPq2wawIR84sGwO1876W6XiGnVv3zSXtHDljuzuuO2B
 cXfaJF8lMBRy4hh8m4CczDtJxnH6viW1Px0vneh6ui5CmtLfrrxLUOu/0vqU9aIWyqwB
 jZMAZGyJXLtw5m968talQqzLGk55Nn0xE6mk+3TaX7DW8zxSqOHfRmQLVABvPTqzxa4z
 bHAAqWPVnSc6yt0sN0qZuK6t/kX3a0Vk6j27Hjh0v0/fxtkeYkKa6f2+u3SMrRp/p6dE
 rwf3pKcgnaPI6iK5km87XDF+BAC1Rk+MVueVn6W6++PkjxPlFF7vpjTGWD5dTJTKjBIK
 SfLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533367; x=1798138167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dxGQRDk8pOmzqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=;
 b=otX6km1KbYhLDrfpwXvNr3M7GHg1fiVxB0dWMNrPkCoCSthjPv/IC/JkMNswotcrBT
 Ldxx/Ye25iGF2H8xVsoeMNWOrqBnPvDLaJ8BHjztxf5Dj8lLYQNPXxRHPo3pDqX2GVF6
 O/bmvYW4yAgsGuCsUvKWzfOkPQtSz9Y+ecXg1J4ex3uM+eWVZaQMPqxEYq1rYQRl4fFo
 Xn2Boop0V2tDwW84mw9QK/qQXuMIpl+3V59F6MW6vBDaccokaU+ernHubz4/Tf3UOjgs
 s8CWSlKtJlMRRF/pJV/2LVrNjPdazWVTcAg2kNB95ZBUURcikR1KQwNujnCt6gPfAW6b
 Xg5A==
X-Forwarded-Encrypted: i=1;
 AL+hErEMOW4SetjD/NxX1e8jjO3G8cXFpgspcL+DjIvv/V3Uz4uBs3CoOaK7DWpOiMLcGEuEtAJCwV9Z8Lo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHvxlWMls1fAEWBxyHW+uavaxWLaxA/1c5q43ARFtQ+lQk15XCY
 im9hdDMRbfGcTLVicSI8ep7OYAx9RRp0zli0Gw0TtCOm5T254BjT5ulMwj3Mze+qXn8rB//bYT8
 JpxanszDCC9oobNggFsSdiLyeD4rBBVK0Jo2ASNrQ5c1D2Zcg5zAq3SLmW05YveO+0WLjWkQ=
X-Gm-Gg: AZFdTZcQOIN+VDB6jpTY3PB9Qrq3dFAFSCxo2wZS+HgE5zfXP4Nj9peuy6VdnPJLD/n
 C7gcdCVyn8lJsDwWtWV5nVzZrlk0fN7W9L94yyf/D8BmXwB5mpX//eQX2xps7t+LlgAhJLnh4l+
 5fOwU+f/cMzFZYUelUuwQgV9wPHgjWQNwRABq9BdptNj9UWt84ZEFEHqnliDTJGIQAIEdWbdXSb
 RTVuXiidXdBrQYFCdf2+T5mI578n+myNU4q4a8/E6CMzK0hBNz+mIdS5WCL75YCqDH/I92Nufay
 LDDCpUkgP9XJbK0fYhxdY7x8RV9bOGGTgicXDnARqjZdgtGjklDbR3osIv9wlcDMueFpZnv4+Hu
 2E79eJw+fPMiJc6J0o556kmfm8G1j3rb2aJtnx/bsWfbA0eHHnSrCLbVZ+6LjUtJ+KCJHdqb7dv
 gkZ43r0hpmqcic
X-Received: by 2002:a17:903:240d:b0:2f0:4ebf:84e3 with SMTP id
 d9443c01a7336-2f54916a5d8mr27470555ad.60.1797533366557; 
 Thu, 17 Dec 2026 10:49:26 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2f0:4ebf:84e3 with SMTP id
 d9443c01a7336-2f54916a5d8mr27470345ad.60.1797533366033; 
 Thu, 17 Dec 2026 10:49:26 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:49:25 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
 abelvesa@kernel.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Subject: [PATCH 23/36] media: qcom: av1e: Return the encoded frames
Date: Fri, 18 Dec 2026 00:16:11 +0530
Message-ID: <20261217184700.2460913-24-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242eb7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=HphQzCWuqiRSbcyzi0UA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: QFipC3MMMD-QZUZ2zr2JG8P9TBiH3-xe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5wAa+nhia1gj
 eNHdyo8jAavr39A1CxdoDKq1d1CSY9qWNGGcW3BgsZQzPmz994PZm/X4FR0MZuJ0YHMSPxy1IAc
 StgecNicdiLyk00qwTuWln8eKh+Ipn4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXz+U9VE076obx
 nEVMexX8BTbQUc8+mf7fsZ5aTcSwAyT2XrgdA6KM32jxuJXhnqHdGCBdVsRXyJ1B3Zm+Bgk8WPI
 mdDpoFDVJxxeulMsuX7r2kxFri1uzXsevNvpCIGkl6G+OrjgOAmpLaYYWdZ4GVVVYDd9NOwBkbO
 g3RITbaLVSzHQBuMNps/I4W3XrgqaHQdV0ioplIVi3ZQZrWc8vz3WWYr4ukzFX6lB/IB44WJvuV
 lAk4UJMurnxqEJwQW0jMbu+vl2GNIBlOJrnkJ261kBd2L3mDPgLpNky2RiSICi8ADHLsqoQKW6Y
 N9ColnOilzA1h4H2/llnTDoVvEBXH5vQaEBUGZKrvOgtulkHtJDuHgJkEieOOrYvTxoji6DAw74
 N7z6nZDbT9ACPCM7LpqWPw0woDpfiUc6TNyeWD/dAAF+mG0M8H3nmwgBtkH6EPSGuE0X4N53UH6
 QDocwTfDD2gFCTrFlgA==
X-Proofpoint-GUID: QFipC3MMMD-QZUZ2zr2JG8P9TBiH3-xe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1011 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware answers each frame with the output buffer, the offset and
length of the bitstream in it, the picture type and the input buffers it
released. Look the buffers up by address, or by the frame tag for an
input the firmware does not name, and complete them.

The firmware output is a frame with a temporal delimiter of its own,
while the CAPTURE buffer must hold a full temporal unit of the low
overhead OBU format with the sequence header on key frames. When a
frame comes back, add a temporal delimiter unless the firmware put one
in, and on key frames the sequence header that
HFI_CMD_SESSION_GET_SEQ_HEADER returned at start, with the frame moved
behind them. The headers can't be written in front at submit with the
output offset: the firmware starts its output there with a temporal
delimiter, which splits the frame into a second temporal unit. An
imported DMABUF is bracketed with CPU access. Key, P and B frames are
flagged from the picture type.

A returned frame frees a slot in the firmware pipeline, so try to run the
next job from a work item: the IRQ thread must not send commands.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 .../platform/qcom/av1e/av1e_hfi_defines.h     |   8 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |   1 +
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 318 ++++++++++++++++++
 3 files changed, 327 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index 8ddc98d0a7ae..b950648fa5da 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -179,6 +179,14 @@
 #define HFI_SYNC_FLAGS_SET_COMPLETED_FENCE_ID		0x1
 #define HFI_SYNC_FLAGS_NEED_PREEMPTION			0x2
 
+#define HFI_PICTURE_TYPE_IDR				0x00000001
+#define HFI_PICTURE_TYPE_P				0x00000002
+#define HFI_PICTURE_TYPE_B				0x00000004
+#define HFI_PICTURE_TYPE_I				0x00000008
+#define HFI_PICTURE_TYPE_CRA				0x00000010
+#define HFI_PICTURE_TYPE_BLA				0x00000020
+#define HFI_PICTURE_TYPE_NOSHOW				0x00000040
+
 /* struct hfi_header */
 struct av1e_hfi_header {
 	u32 size;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 3e7f24323ead..00a70426f9db 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -362,3 +362,4 @@ module_platform_driver(qcom_av1e_driver);
 MODULE_DESCRIPTION("Qualcomm AV1 encoder driver");
 MODULE_FIRMWARE("qcom/vpu/qcav1e8480.mbn");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("DMA_BUF");
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 8e84066d013c..c4041f2368f8 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -21,8 +21,10 @@
  * overhead format) per buffer.
  */
 
+#include <linux/dma-buf.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mem2mem.h>
@@ -54,6 +56,13 @@
 /* Frames queued to the FW per session */
 #define AV1E_MAX_INFLIGHT		8
 
+/* HFI_INPUT_NOT_RELEASED: the FW has not released the input buffer */
+#define AV1E_INPUT_NOT_RELEASED		0xffffffff
+
+/* AV1 spec 6.2.2 obu_type */
+#define AV1_OBU_SEQUENCE_HEADER		1
+#define AV1_OBU_TEMPORAL_DELIMITER	2
+
 struct av1e_buf {
 	struct v4l2_m2m_buffer m2m;
 	struct list_head list;
@@ -73,6 +82,7 @@ struct av1e_buf {
  *	It is the crop bounds, @crop is what gets encoded.
  * @dst_min_size: CAPTURE sizeimage the FW needs for the OUTPUT format.
  * @closing: release in progress, no new job is started.
+ *	The IRQ thread must not queue @work either.
  */
 struct av1e_inst {
 	struct v4l2_fh fh;
@@ -80,6 +90,7 @@ struct av1e_inst {
 	struct mutex lock;		/* see @lock */
 	spinlock_t buf_lock;		/* see @buf_lock */
 	struct av1e_session sess;
+	struct work_struct work;
 
 	struct v4l2_pix_format_mplane fmt_src;
 	struct v4l2_pix_format_mplane fmt_dst;
@@ -216,6 +227,298 @@ static int av1e_set_src_fmt(struct av1e_inst *inst, u32 width, u32 height)
 	return 0;
 }
 
+static void av1e_queue_work(struct av1e_inst *inst)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (!inst->closing)
+		schedule_work(&inst->work);
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+}
+
+static struct av1e_buf *av1e_find_buf(struct list_head *head, u32 daddr, u32 tag, bool by_tag)
+{
+	struct av1e_buf *buf;
+
+	list_for_each_entry(buf, head, list) {
+		if (by_tag ? buf->tag == tag : buf->daddr == daddr)
+			return buf;
+	}
+
+	return NULL;
+}
+
+/* The OUTPUT buffer by its Y address, as av1e_device_run() sent it */
+static struct av1e_buf *av1e_find_src(struct av1e_inst *inst, u32 y_addr)
+{
+	struct av1e_buf *buf;
+
+	list_for_each_entry(buf, &inst->src_inflight, list) {
+		if (buf->daddr + buf->m2m.vb.vb2_buf.planes[0].data_offset == y_addr)
+			return buf;
+	}
+
+	return NULL;
+}
+
+/* Total length of the OBU at @p including header and size, 0 if unknown */
+static u32 av1e_obu_len(const u8 *p, u32 len)
+{
+	u32 hdr = 1, i;
+	u64 size = 0;
+
+	if (!len || !(p[0] & 0x02))
+		return 0;
+
+	if (p[0] & 0x04)
+		hdr++;
+
+	for (i = 0; i < 8; i++) {
+		if (hdr + i >= len)
+			return 0;
+		size |= (u64)(p[hdr + i] & 0x7f) << (7 * i);
+		if (!(p[hdr + i] & 0x80))
+			break;
+	}
+
+	if (i == 8 || hdr + i + 1 + size > len)
+		return 0;
+
+	return hdr + i + 1 + size;
+}
+
+static u8 av1e_obu_type(const u8 *p)
+{
+	return (p[0] >> 3) & 0xf;
+}
+
+static const u8 av1e_td_obu[] = { 0x12, 0x00 };
+
+/*
+ * CPU access to a CAPTURE buffer. An imported DMABUF is bracketed so the
+ * exporter can sync caches. Returns the mapping, NULL if there is none.
+ */
+static u8 *av1e_cap_begin_cpu(struct av1e_inst *inst, struct vb2_buffer *vb,
+			      enum dma_data_direction dir)
+{
+	struct dma_buf *dbuf = NULL;
+	u8 *vaddr;
+	int ret;
+
+	if (vb->memory == VB2_MEMORY_DMABUF)
+		dbuf = vb->planes[0].dbuf;
+
+	if (dbuf) {
+		ret = dma_buf_begin_cpu_access(dbuf, dir);
+		if (ret) {
+			dev_err_ratelimited(inst->core->dev,
+					    "session %u: CAPTURE %u CPU access failed %d\n",
+					    inst->sess.id, vb->index, ret);
+			return NULL;
+		}
+	}
+
+	vaddr = vb2_plane_vaddr(vb, 0);
+	if (!vaddr) {
+		dev_err_ratelimited(inst->core->dev, "session %u: CAPTURE %u has no mapping\n",
+				    inst->sess.id, vb->index);
+		if (dbuf)
+			dma_buf_end_cpu_access(dbuf, dir);
+	}
+
+	return vaddr;
+}
+
+static void av1e_cap_end_cpu(struct vb2_buffer *vb, enum dma_data_direction dir)
+{
+	if (vb->memory == VB2_MEMORY_DMABUF)
+		dma_buf_end_cpu_access(vb->planes[0].dbuf, dir);
+}
+
+/*
+ * Build the AV1 stream from the FW output: every temporal unit starts with a
+ * temporal delimiter and a key frame carries the sequence header returned by
+ * HFI_CMD_SESSION_GET_SEQ_HEADER, unless the FW already put them in. The
+ * result is moved to the start of the buffer. Returns the new length, 0 if
+ * the headers don't fit.
+ *
+ * The headers can't be written in front of the frame at submit: the FW
+ * starts its output at the output offset with a temporal delimiter of its
+ * own, which would split the frame from them into a second temporal unit.
+ */
+static u32 av1e_fixup_bitstream(struct av1e_inst *inst, u8 *base, u32 cap, u32 offset,
+				u32 len, bool key)
+{
+	struct av1e_seq_hdr *seq = &inst->sess.seq_hdr;
+	u32 td_len = 0, seq_len = 0, seq_skip = 0, hdr_len, payload, total;
+	const u8 *seq_data = seq->buff.kva;
+	u8 *data = base + offset;
+	bool has_seq = false;
+
+	if (!len)
+		return 0;
+
+	dev_dbg(inst->core->dev, "session %u: fw output %u bytes at %u: %*ph\n",
+		inst->sess.id, len, offset, (int)min_t(u32, len, 16), data);
+
+	/* Keep a FW temporal delimiter of any length, the size can be padded */
+	if (av1e_obu_type(data) == AV1_OBU_TEMPORAL_DELIMITER)
+		td_len = av1e_obu_len(data, len);
+
+	if (len > td_len)
+		has_seq = av1e_obu_type(data + td_len) == AV1_OBU_SEQUENCE_HEADER;
+
+	if (key && !has_seq && seq_data) {
+		seq_len = READ_ONCE(seq->len);
+		if (seq_len && av1e_obu_type(seq_data) == AV1_OBU_TEMPORAL_DELIMITER)
+			seq_skip = av1e_obu_len(seq_data, seq_len);
+		seq_len = seq_len > seq_skip ? seq_len - seq_skip : 0;
+	}
+
+	payload = len - td_len;
+	hdr_len = td_len ?: sizeof(av1e_td_obu);
+	total = hdr_len + seq_len + payload;
+	if (total > cap) {
+		dev_warn_ratelimited(inst->core->dev,
+				     "session %u: no room for OBU headers (%u > %u)\n",
+				     inst->sess.id, total, cap);
+		return 0;
+	}
+
+	/* The FW TD lands below its payload, so it moves first */
+	if (td_len)
+		memmove(base, data, td_len);
+	memmove(base + total - payload, data + td_len, payload);
+	if (!td_len)
+		memcpy(base, av1e_td_obu, sizeof(av1e_td_obu));
+	if (seq_len)
+		memcpy(base + hdr_len, seq_data + seq_skip, seq_len);
+
+	return total;
+}
+
+/*
+ * Run av1e_fixup_bitstream() on the CAPTURE buffer. Returns the payload, 0 if
+ * the buffer can't be accessed by the CPU.
+ */
+static u32 av1e_finish_bitstream(struct av1e_inst *inst, struct vb2_v4l2_buffer *vbuf, u32 cap,
+				 u32 offset, u32 len, bool key)
+{
+	struct vb2_buffer *vb = &vbuf->vb2_buf;
+	u8 *vaddr;
+
+	vaddr = av1e_cap_begin_cpu(inst, vb, DMA_BIDIRECTIONAL);
+	if (!vaddr)
+		return 0;
+
+	len = av1e_fixup_bitstream(inst, vaddr, cap, offset, len, key);
+	av1e_cap_end_cpu(vb, DMA_BIDIRECTIONAL);
+
+	return len;
+}
+
+static void av1e_frame_done(struct av1e_session *sess,
+			    const struct av1e_hfi_cmd_encode_frame_done *done, bool error)
+{
+	struct av1e_inst *inst = sess->priv;
+	struct av1e_buf *src = NULL, *dst = NULL;
+	enum vb2_buffer_state state;
+	u32 released, len;
+	unsigned long flags;
+	bool key, miss = false;
+
+	/* Slot 1 is Y and slot 3 UV, slot 0 (metadata) is not sent */
+	if (done->input_released[1] != AV1E_INPUT_NOT_RELEASED)
+		released = done->input_released[1];
+	else if (done->input_released[3] != AV1E_INPUT_NOT_RELEASED)
+		released = done->input_released[3] - sess->yuv_req.size[1];
+	else
+		released = AV1E_INPUT_NOT_RELEASED;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (done->output_buffer) {
+		dst = av1e_find_buf(&inst->dst_inflight, done->output_buffer, 0, false);
+		if (dst) {
+			list_del_init(&dst->list);
+			inst->num_dst_inflight--;
+		}
+	}
+
+	if (released != AV1E_INPUT_NOT_RELEASED) {
+		src = av1e_find_src(inst, released);
+		if (!src) {
+			miss = true;
+			src = av1e_find_buf(&inst->src_inflight, 0, done->tag, true);
+		}
+		if (src) {
+			list_del_init(&src->list);
+			inst->num_src_inflight--;
+		}
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	dev_dbg(inst->core->dev,
+		"session %u: done tag %u pic 0x%x out 0x%x+%u len %u in 0x%x skip %u err %d\n",
+		sess->id, done->tag, done->picture_type, done->output_buffer, done->start_offset,
+		done->output_len, released, done->skip_frame, error);
+
+	if (done->output_buffer && !dst)
+		dev_warn_ratelimited(inst->core->dev, "session %u: unknown output 0x%x\n",
+				     sess->id, done->output_buffer);
+	if (miss)
+		dev_warn_ratelimited(inst->core->dev, "session %u: unknown input 0x%x, tag %u\n",
+				     sess->id, released, done->tag);
+
+	state = error ? VB2_BUF_STATE_ERROR : VB2_BUF_STATE_DONE;
+
+	if (src) {
+		src->m2m.vb.sequence = inst->sequence_out++;
+		vb2_buffer_done(&src->m2m.vb.vb2_buf, state);
+	}
+
+	if (dst) {
+		struct vb2_v4l2_buffer *vbuf = &dst->m2m.vb;
+		u32 cap = vb2_plane_size(&vbuf->vb2_buf, 0);
+
+		key = done->picture_type & (HFI_PICTURE_TYPE_IDR | HFI_PICTURE_TYPE_I);
+		len = done->output_len;
+		if (error) {
+			len = 0;
+		} else if ((u64)done->start_offset + len > cap) {
+			dev_warn_ratelimited(inst->core->dev,
+					     "session %u: output %u+%u past the %u byte buffer\n",
+					     sess->id, done->start_offset, len, cap);
+			len = 0;
+			state = VB2_BUF_STATE_ERROR;
+		}
+
+		vbuf->vb2_buf.planes[0].data_offset = 0;
+		if (len) {
+			len = av1e_finish_bitstream(inst, vbuf, cap, done->start_offset, len, key);
+			if (!len)
+				state = VB2_BUF_STATE_ERROR;
+		}
+
+		vb2_set_plane_payload(&vbuf->vb2_buf, 0, len);
+		vbuf->flags &= ~(V4L2_BUF_FLAG_KEYFRAME | V4L2_BUF_FLAG_PFRAME |
+				 V4L2_BUF_FLAG_BFRAME);
+		/* A skipped frame (no output) is neither */
+		if (len && key)
+			vbuf->flags |= V4L2_BUF_FLAG_KEYFRAME;
+		else if (len && (done->picture_type & HFI_PICTURE_TYPE_B))
+			vbuf->flags |= V4L2_BUF_FLAG_BFRAME;
+		else if (len)
+			vbuf->flags |= V4L2_BUF_FLAG_PFRAME;
+		vbuf->vb2_buf.timestamp = ((u64)done->pts_hi << 32) | done->pts_lo;
+		vbuf->field = V4L2_FIELD_NONE;
+		vbuf->sequence = inst->sequence_cap++;
+		vb2_buffer_done(&vbuf->vb2_buf, state);
+	}
+
+	av1e_queue_work(inst);
+}
+
 /* Atomic context, core->sess_lock held */
 static void av1e_session_err(struct av1e_session *sess)
 {
@@ -228,6 +531,7 @@ static void av1e_session_err(struct av1e_session *sess)
 }
 
 static const struct av1e_session_ops av1e_session_ops = {
+	.frame_done = av1e_frame_done,
 	.error = av1e_session_err,
 };
 
@@ -351,6 +655,18 @@ static void av1e_device_run(void *priv)
 	v4l2_m2m_job_finish(inst->core->m2m_dev, ctx);
 }
 
+/*
+ * Re-scheduling. Runs from a work item so that neither the IRQ thread nor the
+ * device_run path sends commands with each other's locks.
+ */
+static void av1e_work(struct work_struct *work)
+{
+	struct av1e_inst *inst = container_of(work, struct av1e_inst, work);
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+
+	v4l2_m2m_try_schedule(ctx);
+}
+
 const struct v4l2_m2m_ops av1e_m2m_ops = {
 	.device_run = av1e_device_run,
 	.job_ready = av1e_job_ready,
@@ -833,6 +1149,7 @@ static int av1e_open(struct file *filp)
 	spin_lock_init(&inst->buf_lock);
 	INIT_LIST_HEAD(&inst->src_inflight);
 	INIT_LIST_HEAD(&inst->dst_inflight);
+	INIT_WORK(&inst->work, av1e_work);
 	inst->timeperframe.numerator = 1;
 	inst->timeperframe.denominator = AV1E_DEF_FPS;
 
@@ -875,6 +1192,7 @@ static int av1e_close(struct file *filp)
 	spin_lock_irqsave(&inst->buf_lock, flags);
 	inst->closing = true;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
+	cancel_work_sync(&inst->work);
 
 	/* Waits for a running job and stops the session */
 	mutex_lock(&inst->lock);
-- 
2.43.0

