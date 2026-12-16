Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534A6606A33B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U/oJtMrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TXWOmjrG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE8CA112C40;
	Wed, 16 Dec 2026 20:54:22 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA1FF10F526
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:59 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6daY3467208
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SkuYBTH+PfSzF7bWTM3tKVZ0QlX+oH4AHLDZATuQylo=; b=U/oJtMrFbpGF+jr4
 TckEGY0bbUVrCCE2apO75QCRi+DipluJxDl5/RPDRSatKPzpbEi4Xrh/HJa57gXw
 KWds3D8IAqrhE105HHUD8NCQVnfEgQ+82VeTdjMx9+XaRr6Kg7bSyX7gHNcJ5FN9
 J7wLMMBboGDhfyz1jNvzra8/17qgXC1c6cOiH6wVmJgCLTk3kmiomzIwXiMQ7Dyp
 Fwg+SXgM5nYtttMJw6WoSnRhWjuE+/BfqJX2Shv+TpVjDA9DpgMVv3ELw0lpNGMj
 ppYK7tum2dauP7sP58c0RTQesMJs/iJGWMkx48MTy1pI6UfnofDnwCHY3pf81J4G
 eQWIGA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csqa6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99082f450bfso1494753241.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797454438; x=1798059238;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SkuYBTH+PfSzF7bWTM3tKVZ0QlX+oH4AHLDZATuQylo=;
 b=TXWOmjrGnhw07qsQ6719Qb9s8L0o6GHYpqbYyYIlu9U1y+RD2IWg6vSBrafFoPo9Z3
 DQl9B4jWDDH8ZA+H1R8s3EyzVukTvwvo5qdqufF5/J4V6KkoeaXPEyFPOdY1X53yJIs7
 8pQOO0fkb4FsMufjRSUon8oyVXofOaIFCNdq50HB+ufOQFoLuIm8pAb6nt3UCy8c/Yb7
 GzpglxK+ma446FRnlcXC+DwPBWWImKP9cOqC8ZhBDp52Q7BF6uSm+dtAmmY/SMTwneRT
 MOKQzFEHpsgVle4w9jIZxDBUywORCYFK/Ttbbsz//Q0VuzfKFlPOmm9AN1SWPbK8ppx4
 3M6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454438; x=1798059238;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SkuYBTH+PfSzF7bWTM3tKVZ0QlX+oH4AHLDZATuQylo=;
 b=AwE60wKgVkjI4nOQ4g8ULYezxyqVMKRO9m5zlBSDCLLljcHSaEmdVs/k7wqsXfevpW
 1RgX9d4ibxLWLFP93oGkp3pVydm2fFqzjyPlnaYgWSaYG6VND5fJrFGGstjj2ehadVC9
 6xGZ+SZn31PcJ732l4Jiqm8vb3786JhdthoEClG5e8/1m+TLB962pWeP15G2cSgdany8
 r3NnWZ/xe+IQekPGGs7SYsz3s94wlkawjDc8on4aQbvjWbVbcQS/aNlt8TKmALMsVnLS
 tABqcFdB5DGRlUljMsQb6nrGsutEONhT6ZeTKqX3bQyIdEqRJ0WTlh8MJz2GQBZPAf+o
 KZOA==
X-Forwarded-Encrypted: i=1;
 AL+hErFG/wR9eOWpSHBEydFLEeHfXgkh9JCn4sEdR8Q7TDxvRUYjXptopouoMHCJ7wsEEDVhU+/n5IMYL8M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFWRt//ieNXF1Cl+78AMBQnTKiaSZ8o/M/8BDEN33NJr0jSsIL8
 8Ohdy6d4GbQBMV0sDJ/eHj6d/BMDN7ZCy8Z7bEpZRhEe9K7Pc7kLM6kLGRp5gh07ql5iuffLrXD
 KTnBO7CYgx3dLlc32IhcaaVNGw8SK3uQZvwUqWP7aN56fHZFFlnbYDUUQlygwQ+B2QL/WNMg=
X-Gm-Gg: AZFdTZe0IRBIbDj3o2SPcGpnmfUTk8gdqgvih0+YfS5bK0rPDmflPMXRp1X74HGE+g7
 Xk3tygsOz37ueVV2FHD9l/FAjDRgfB1m4UScC4l+HrKwaAh72QtiVwOkUcfFr8TlC/OTCacvFT8
 OnX8G2HSQ8yF3hAJoTETjezTFdmphkj+dOgeNVc95BWstDCGTJ87fVHsWvb/PyGanC5iIQan39g
 O1HVY5yHAJXBi5TUt8ZEvsDDubfNKgAo4KAnqfZr3BSFbnnchvZlCjqaTuyuX/+FEbKN2drxWRP
 NYlE7rjPZZsdJmGEuTpUBcWY6P9vqD9ZqN1VibK5jrIe6jXLqQmNkgWuzHarIM8KDie41mrrDI5
 AQOCv5eU0hBADtcn+9YCw6Y7HQmUVWiANzZ22zgIyJ5apKqsrXH8ZNWKCqqmSFD2cTJ8hcvnPSG
 uTyVD0zK3VFwiaWfWLrXr/wqvOttIJ7LFg+XqnO2kfY+0lAmyYgL5JrEvZDC6YrAqTR3X5YydIl
 OGLoThs9zX5rg==
X-Received: by 2002:a05:6102:8652:20b0:7db:1bef:f801 with SMTP id
 ada2fe7eead31-7dbd01a03b3mr1755987137.9.1797454438118; 
 Wed, 16 Dec 2026 12:53:58 -0800 (PST)
X-Received: by 2002:a05:6102:8652:20b0:7db:1bef:f801 with SMTP id
 ada2fe7eead31-7dbd01a03b3mr1755970137.9.1797454437563; 
 Wed, 16 Dec 2026 12:53:57 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm8115024f8f.32.2026.12.16.12.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:53:56 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:36 +0100
Subject: [PATCH 2/4] misc: fastrpc: Drop in-flight contexts only after the
 DSP has shut down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-2-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
 ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
 srini@kernel.org, jianping.li@oss.qualcomm.com, mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10633;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=rAzv8NK0/5RJM1C4FB/ZS1HzWigtdrbsE7gCmg1iSKk=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpcm+KfYeWHSF5YnlyX9AZ7O5nMFPJ1oC6jX
 0f0SZFelVuJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XAAKCRDxFAhMCGER
 EUoCD/9OA7QIMiq2J9RaAl/TkFEUgP3+jRXU5HosilZuqOdG+pCARe4i4BP2Q1QzSpmRlpIzVPN
 +LqOGQCsnidLp+aLACL4QL9T2Xd3w6dHrsc8IW2uQBVrQaUeb1nAAF/hDVjvWEPTyPUpIzcvHwh
 bfy+iJF2/1KR0phBy3J6YDrztvi5gQlU2wyBLzsNxYjTN+DqxfrnsDO/z1UBtYdum6Sogi/E9Pr
 LpHyd+zOhAtNiQgH0vrNgRJIxIae/Fsa3vmy5tVHL7ypUDTmTAcuTGGJZByCua3zVhZXZeBpeo/
 918DlsJAvbzErpQWnfxEQc6JMhsKRZNt7cEpD86tDXrMR6vb5t9miWGgG2k+HbqoCnpfE4QuZbF
 Ht4d4JP/kHK/Pw3D5yWPgv7o3fzWr9sVywoDrUlFLyu/A5FtxG7tii8z1m1z+qrbKRXcfU0asNL
 N0Wo/sehZi018qr/Drf9ujb1vj3Onvtwkt1izKgTUdDDUeYR6zeCtK6eg3LV50OeIYR3yEgixiQ
 JJ+bucCxZdipTzpiiRANNzdXl+JpE4sl3Ur0i7JrwoWopA6rJz9ZRwq9fU0zVL1jxNZq2HukwtQ
 ZD3hz6RA+SEYX5d3UHykamm0Eq5iVX486PDtmyXwscmN64Bkf8srD4aZEccmQLF6lObxZnQi6aT
 Noa7EzatMd4caXA==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22fa67 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtRYDbiKIiOtAPMssEsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3P9is0un23UU
 zlIdCcb8BOKDoNPFX9jtnId5YQrtHTTcvW33XDWOEt8yZgJutrgdwsUvzpG02MMKTqaqh4SI9g9
 HMW7HLt5KFO519NJwMasSFCgN++iFe8=
X-Proofpoint-ORIG-GUID: 3SQFZ7C6xnqpLF7vMWRgRMCZ4S6ktEZd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXwUJikOsFdyC0
 GXUnTe5EOfOcj11wamNL7jmrOxHDw7oeZGQJjMT23UPH4Xgs6p0L6aAd8SCynrD0p/gNZ4YB29l
 LfkbaG1JxycSBHWPjpA75BsT4ts59+pd+KJjsqusuS9yevQ846jRGNQVLdaoJEotNglL8UGqeAz
 ONmTQLqt/LRKeg8HgTsUqqLTdTeHGsB4DC+iHoltkhtmz6WL/gtdC3x4vUK2f89Yfd8rvFwmfZl
 r4Ky91xWcofpUmeablvn3BlkqkkUkAqRImRtkU1kCnImi5jMcawxRlsVEvG1H5EoIqmC9zfMiLR
 vKqNzifWYJXr3r4EXpQBudPk89Xr2dgZSVAReVgr0cFNylf2txlMe9vCY5O1JcxZK8rM/v5Nl6S
 3adhtigXZ782zVDQ6bxZx362TJ0zESR3FyIzlBPo/ixOXXINxnmAsKcvtXHLJKL/GS/7iyNJqCf
 tcvZY/972kGnQebA+Xw==
X-Proofpoint-GUID: 3SQFZ7C6xnqpLF7vMWRgRMCZ4S6ktEZd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083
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

fastrpc_rpmsg_remove() runs from rproc_stop_subdevices(), before
rproc->ops->stop() powers the remote processor off, 250 to 300 ms
earlier on a Glymur CRD. Since commit 5cb8f2410bee ("misc: fastrpc: drop
the DSP-response reference on channel removal") for the pending
contexts, and commit 28b1f55cba43 ("misc: fastrpc: fix context leak and
hang on signal-interrupted invoke") for the interrupted ones,
fastrpc_notify_users() drops their DSP-response reference at that point.
This frees their buffers and maps, and unmaps them from the compute-cb
IOMMU domains, while the DSP may still be using them.

On recovery of a crashed ADSP with the FastRPC daemons attached, the
DSP's late accesses then raise SMMU context faults on a compute-cb SID,
and the ADSP reports a NoC error on its next start and stays offline:

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfff92680, fsynr=0x50013, cbfrsynra=0x1004, cb=31
  [... 9 more on the same context bank ...]
  remoteproc remoteproc1: stopped remote processor adsp
  qcom_q6v5_pas 6800000.remoteproc: watchdog received: NOC_error.c:346:NOC ERROR DETECTED.
  remoteproc remoteproc1: can't start rproc adsp: -110

Take over the DSP-response reference of these contexts when the channel
is removed, and drop it on QCOM_SSR_AFTER_SHUTDOWN, once the remote
processor is down. The put_work_scheduled flag tells whether the
response handler already scheduled the put of that reference: whichever
of the handler and the removal sets it owns the reference, so a context
cannot be freed while it waits.

The subsystem restart (SSR) state is per remote processor and lives as
long as the module, as the event comes after the channel and its context
are gone. Its notifier is registered under the SSR name that
qcom_rproc_ssr_name() finds for the channel. Without SSR events, e.g.
without QCOM_RPROC_COMMON, the references are only dropped at module
exit: leaking the in-flight contexts of a removed channel is better than
freeing memory the DSP may write to.

This depends on the compute-cb devices outliving the channel, as the
deferred put frees memory allocated against them, so backports also need
"misc: fastrpc: Keep compute-cb devices across channel removal".

Fixes: 5cb8f2410bee ("misc: fastrpc: drop the DSP-response reference on channel removal")
Fixes: 28b1f55cba43 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Closes: https://lore.kernel.org/all/axxy2eHhgMi4rvXo@tern/
Cc: stable@vger.kernel.org
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/Kconfig   |   1 +
 drivers/misc/fastrpc.c | 157 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 156 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 61eeca556c0f..9d1879f88da4 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -269,6 +269,7 @@ config QCOM_FASTRPC
 	tristate "Qualcomm FastRPC"
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on RPMSG
+	depends on QCOM_RPROC_COMMON || !QCOM_RPROC_COMMON
 	select DMA_SHARED_BUFFER
 	select QCOM_SCM
 	help
diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 8df69ca393c6..e55d182bd79b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -24,6 +24,7 @@
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <uapi/misc/fastrpc.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/remoteproc/qcom_rproc.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/bitops.h>
@@ -290,6 +291,8 @@ struct fastrpc_invoke_ctx {
 	atomic_t put_work_scheduled;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
+	/* in fastrpc_ssr.ctxs while the DSP-response put waits for shutdown */
+	struct list_head ssr_node;
 	struct completion work;
 	struct work_struct put_work;
 	struct fastrpc_msg msg;
@@ -336,6 +339,8 @@ struct fastrpc_channel_ctx {
 	u64 remote_heap_size;
 	/* set when remoteproc has an IOMMU; use iommu_map instead of hyp_assign */
 	bool use_iommu_map;
+	/* subsystem restart state of the remote processor, see fastrpc_ssr */
+	struct fastrpc_ssr *ssr;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -378,6 +383,30 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
+/*
+ * A channel is removed from rproc_stop_subdevices(), before the remote
+ * processor is powered off, and the DSP may still access the buffers of the
+ * invocations it was handling. The DSP-response reference of these contexts,
+ * which frees and unmaps their buffers, is therefore only dropped once the
+ * remote processor is down, on QCOM_SSR_AFTER_SHUTDOWN.
+ *
+ * There is one instance per remote processor, named after its SSR name and
+ * kept for as long as the module is loaded, as that event comes after the
+ * channel and its context are gone.
+ */
+struct fastrpc_ssr {
+	struct list_head node;
+	const char *name;
+	struct notifier_block nb;
+	void *notifier;
+	/* Protects ctxs */
+	spinlock_t lock;
+	struct list_head ctxs;
+};
+
+static LIST_HEAD(fastrpc_ssr_list);
+static DEFINE_MUTEX(fastrpc_ssr_mutex);
+
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -767,6 +796,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 		return ERR_PTR(-ENOMEM);
 
 	INIT_LIST_HEAD(&ctx->node);
+	INIT_LIST_HEAD(&ctx->ssr_node);
 	ctx->fl = user;
 	ctx->nscalars = REMOTE_SCALARS_LENGTH(sc);
 	ctx->nbufs = REMOTE_SCALARS_INBUFS(sc) +
@@ -2832,6 +2862,123 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				  cctx->vmperms, cctx->vmcount);
 }
 
+/* Drop the DSP-response references held until the remote processor stopped */
+static void fastrpc_ssr_release(struct fastrpc_ssr *ssr)
+{
+	struct fastrpc_invoke_ctx *ctx, *n;
+	unsigned long flags;
+	unsigned int count = 0;
+	LIST_HEAD(ctxs);
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_splice_init(&ssr->ctxs, &ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+
+	list_for_each_entry_safe(ctx, n, &ctxs, ssr_node) {
+		list_del_init(&ctx->ssr_node);
+		fastrpc_context_put(ctx);
+		count++;
+	}
+
+	if (count)
+		pr_debug("fastrpc: %s: released %u in-flight contexts\n",
+			 ssr->name, count);
+}
+
+static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
+			      void *data)
+{
+	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
+
+	if (event == QCOM_SSR_AFTER_SHUTDOWN)
+		fastrpc_ssr_release(ssr);
+
+	return NOTIFY_OK;
+}
+
+/*
+ * The SSR state of the remote processor of channel @rpdev. Without SSR events
+ * for it, the state is only looked up by the channel @label and gets no
+ * notifier.
+ */
+static struct fastrpc_ssr *fastrpc_ssr_get(struct rpmsg_device *rpdev,
+					   const char *label)
+{
+	const char *ssr_name = qcom_rproc_ssr_name(&rpdev->dev);
+	const char *name = ssr_name ?: label;
+	struct fastrpc_ssr *ssr;
+	void *notifier;
+
+	guard(mutex)(&fastrpc_ssr_mutex);
+
+	list_for_each_entry(ssr, &fastrpc_ssr_list, node)
+		if (!strcmp(ssr->name, name))
+			return ssr;
+
+	ssr = kzalloc_obj(*ssr);
+	if (!ssr)
+		return NULL;
+
+	ssr->name = kstrdup_const(name, GFP_KERNEL);
+	if (!ssr->name) {
+		kfree(ssr);
+		return NULL;
+	}
+	spin_lock_init(&ssr->lock);
+	INIT_LIST_HEAD(&ssr->ctxs);
+	ssr->nb.notifier_call = fastrpc_ssr_notify;
+
+	/*
+	 * Without a notifier, the references are dropped at module exit: for
+	 * the in-flight contexts of a channel, a leak is better than freeing
+	 * memory the DSP may write to.
+	 */
+	notifier = ssr_name ? qcom_register_ssr_notifier(ssr->name, &ssr->nb) :
+			      ERR_PTR(-ENODEV);
+	if (IS_ERR(notifier))
+		dev_warn(&rpdev->dev,
+			 "no SSR notifier for %s (%pe), deferred releases wait for module exit\n",
+			 ssr->name, notifier);
+	else
+		ssr->notifier = notifier;
+
+	list_add_tail(&ssr->node, &fastrpc_ssr_list);
+
+	return ssr;
+}
+
+static void fastrpc_ssr_destroy_all(void)
+{
+	struct fastrpc_ssr *ssr, *n;
+
+	list_for_each_entry_safe(ssr, n, &fastrpc_ssr_list, node) {
+		if (ssr->notifier)
+			qcom_unregister_ssr_notifier(ssr->notifier, &ssr->nb);
+		fastrpc_ssr_release(ssr);
+		list_del(&ssr->node);
+		kfree_const(ssr->name);
+		kfree(ssr);
+	}
+}
+
+/*
+ * Called on channel removal, with the user lock held. The DSP will never
+ * answer @ctx, but may still access its buffers until it is shut down: take
+ * over the DSP-response reference, unless the response handler already
+ * scheduled its put, and drop it once the remote processor is down.
+ */
+static void fastrpc_context_put_after_shutdown(struct fastrpc_invoke_ctx *ctx)
+{
+	struct fastrpc_ssr *ssr = ctx->cctx->ssr;
+
+	if (atomic_xchg(&ctx->put_work_scheduled, 1))
+		return;
+
+	spin_lock(&ssr->lock);
+	list_add_tail(&ctx->ssr_node, &ssr->ctxs);
+	spin_unlock(&ssr->lock);
+}
+
 static void fastrpc_notify_users(struct fastrpc_user *user)
 {
 	struct fastrpc_invoke_ctx *ctx;
@@ -2840,7 +2987,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		fastrpc_context_put_after_shutdown(ctx);
 	}
 	/*
 	 * Invoker ref for a parked context is released by fastrpc_user_free()
@@ -2849,7 +2996,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->interrupted, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		fastrpc_context_put_after_shutdown(ctx);
 	}
 	spin_unlock(&user->lock);
 }
@@ -2923,6 +3070,11 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
+	data->ssr = fastrpc_ssr_get(rpdev, domain);
+	if (!data->ssr) {
+		err = -ENOMEM;
+		goto err_free_data;
+	}
 	dev_set_drvdata(&rpdev->dev, data);
 
 	err = fastrpc_cb_devices_create(rpdev);
@@ -3119,6 +3271,7 @@ module_init(fastrpc_init);
 static void __exit fastrpc_exit(void)
 {
 	unregister_rpmsg_driver(&fastrpc_driver);
+	fastrpc_ssr_destroy_all();
 	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
 	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
 }

-- 
2.53.0

