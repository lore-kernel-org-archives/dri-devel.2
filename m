Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5F2606A680
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnWu4roW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2xQhwSY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C87C10E45C;
	Thu,  3 Dec 2026 05:41:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4565C10EA05
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:41:41 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B336I11098603
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 05:41:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=; b=VnWu4roWWMTwQV/Q
 oDl35GkZUyTWhnJ0FZFWQfo0v2LeUGwIDmQvA3V2OzMaSa0hvHZYT1E6FA2bfOzC
 kuAUOjzRpud/dgVrMT665DRQB2SfgcDk45jGb7l6yu9HbmUonRtTnGqicncMm5Tl
 pCEdEGUirbFu7h1xmkjPj7UzkNXBOPzz9kIhS2LFi4W3tbS28r38luFiA31VDAFZ
 cJ0v7azrjWDN1aua6RGT5jAHIUL+FbwdMXXbjwo+ZnJe+wenM7m4LD+GQDXp6JHC
 jSq7wiTQHmcD0ot8fOx0ZImnXwt93Y0izcPhhjBGUDlYI4XQKC8EfMYvDIVyRLvQ
 B8BpQQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdru8q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:41:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b42ebf632cso10817709a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796276499; x=1796881299;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
 b=a2xQhwSYan5m4hGHTadDCSatdMjlVGea7aXfCSYuh7q+bNQR2+1yKm6b7j1QfSbU9m
 z4wjOKUScnnvwVyKA/JKwJlw++bIb9jSlVHXidE4sl50lNliv9w/7O0rfTPJmcWszj0l
 NTKtZWzNhLhwIkC5Gv7XgpkVTvhTEEjrtGZNOHhQPXYJHydzglkfqcHUce8pOcsjCHkq
 spXYVdc4K7HvrNouJnmw6pJDZfqrXxO8VrrpCzzFZLk6uFJfP62Zor8RDNKHUN8tVDsf
 XOmd8BFNFv7Db2Aa7S4+bM7LCZmGk4rPW2spPPJz+iGMceBlJduBwzBLnCiE+4PXOUbk
 I/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276499; x=1796881299;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
 b=zFeqmzwIeAFNVGG1h4EpLTMoTRPMmtz4XMLCa0nyPMSDM+hKTGomPZiHdooBBQtOlO
 CEzhdlRLuIe0OVUKWOIYzEtJWORtlFYo061UrWKXWZVJ0sVKiWwH7Nz87Veb6LoOoK1i
 Zwqb3JjiLECjJhKcJyDeCouJvWI1ycJ3HS19k9YuBnaOP2ubIdUJM8linlsn5rjUVZO7
 t82REohOyoGkFZUL1chLyVxiFFnk0yn1qq+5vQdoAJpt1OKzwMJABEt5hT+jvo60DNzT
 g/NqGdLKbJRy2eUkgnBGBuH0tqHyDvHIbSuRW7x6MQCSxt882UYZHS+Wf6ZP+tGcOps0
 w4lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFXIjZJ27uH1XQOjNQNhywAqtXtf0SWhSEz315xoAUaZb6LpaswnQ5nK9dq5dVwjFVZrTJAFa3N1i4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/TDkkyGrK6nVABfjtWSWrmjutJan646O3eZ2ddmWmKWPHseX2a
 eJQh3nUdbRlOV8R0jF8yGzU/tts2vgKbSwQiCyWrR7A+l/ZhUV2nIaeYlS/E7w0gqCrlplL36gW
 VxIL/hj2SNwo502C4Pr6gZVGKGe5QLRmukTJxkDDspeY6L31sEOMcC7DxA8UJAwa350LaFJqqrM
 5xTvw=
X-Gm-Gg: AZFdTZeEYA2bQ3RLHrMgkfqJnsbWC42lKmvtUQV8ispXHNtIoFB2g6Bl2IYhnNV234b
 Q2TBCEv2IJTSj5UqlwRImN7MRzQswRq61E+SRMZYEpaeh8IVokFpMB7w7Znr4RsYce05pHhJ4uW
 kY4wdjXks7rRoIQjJCBqXfyKlYPWL/slEZA5H4WylpvtfZ5ElGzzDWj0ldRAyvF7btvu+WmVr6A
 ubR58H4J9X7gy7yM107wPuqbuUU03ZfDKBDygJFIRGby/PXqfDkHZOvLgmA3LUVly4oCh0qZ8T3
 ckFXlz/uvCdyUpLcOvfnpxIyHOGHMY3aDcNTK2+5/NJnGEb/R490BA5lEmQQjSk0dmma91qqSBC
 76FyetuisiVTjsqKCkjHCbpqfnaA1uus3zMlpMsFi5Add3ay10nIzbZoYipZswuSbkAi7Dpj08S
 ye0F649Q==
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id
 98e67ed59e1d1-3b5728d2f1amr13159557a91.31.1796276498697; 
 Wed, 02 Dec 2026 21:41:38 -0800 (PST)
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id
 98e67ed59e1d1-3b5728d2f1amr13159531a91.31.1796276498161; 
 Wed, 02 Dec 2026 21:41:38 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:37 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 11:11:29 +0530
Subject: [PATCH 1/2] misc: fastrpc: create ADSP duplicate sessions before
 registering devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-1-b5e56e5c895f@oss.qualcomm.com>
References: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
In-Reply-To: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=2984;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=aI7PVbNXWmTOV7lsf3l6vlZzZQpcKj2D+MlPqCWadEU=;
 b=lRLBSp9v0Quo21niis/R7IOLvdVvqSC5uZWyFgCbjDAZVew0AScvI21tpP8eQ0i3hkRA5Vf+i
 TtWbBEdw7qCC6tAMZkpUXUIuQxDSvD83cvzlrLtouppRZkxFz1Rg9YP
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: dpeqre8HmA1pt2i8GYCi0d1ALROfCNak
X-Proofpoint-GUID: dpeqre8HmA1pt2i8GYCi0d1ALROfCNak
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b110114 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=neqngfxrCFBh09NJJuwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX/HyyojhgYqyj
 /eMxHf1e3YqeodrxZOfRxcpacgdB1cV4anNnlulbruI2WN7M6AUJiTNPUndFH/UotBcTt2ZeG6+
 O0qZvSnIuWoh0oj80EQVS73bM+heVTQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfXxVRVeDRN+Kur
 Sdf1dX8hyXl43TE+pLO7mEe47u+JKLsJ//BLXqneCVlVqpSdcK1Rk1qge5w8RNSOXbad+bl20/p
 KlvMD4+AkkJg85SwgwNURc9QAOELHghFPb1I43rlj39a2zgPqwc++0Vk9bDGZ436Lclzg0aUI34
 tbpyfpaTlrVy/rs9+mR+ZIdKhma9Y1m1wS9kstYCyJ3mvhSab4bvq02esXBgrTXcjC0zUP2b0ze
 cOPDXtuB8zJJ5yVwmnWYI6VOY/yG9rBUhnU8850o7/ZdlYJa/QkKwq6gtFaGpugy86WDhShKTwf
 vN17vTyVdgv0exzwBDwKVxnM1BkA7kc9+9V/eg5RuTJRPDt4/dvdMf+NKPORbMvmOKtY71b3j5u
 CuP/lMMrklVi4fIb9VtrAPS2vw7nlXfyyshAgyLpbJqMkTJLfJxskk4e1hq4sAOELuTjc0fWXj0
 Ib8R6r/0SbiuSRrLBZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030022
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_rpmsg_probe() appends the ADSP duplicate sessions at the end of
probe, after fastrpc_device_register() has already exposed the device
nodes to userspace. This leaves a window in which:

 - an open() can only be served by the real CB sessions and may fail
   with all sessions in use, which is exactly what the duplicate
   sessions are meant to avoid;

 - the duplicates are memcpy()'d from the last session. If that session
   has already been handed out, the copies are created with used = true.
   fastrpc_session_free() only clears the flag of the session it is
   given, so these copies can never be allocated again.

Create the duplicate sessions right after the CB devices are created
and before any device node is registered, so that the session table is
complete and unused by the time userspace can access it.

While moving the block, drop its local 'flags' declaration, which
shadowed the one already declared at function scope.

Fixes: 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session creation to the driver")
Co-developed-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 1dcc8602a380..cb0972722e08 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2792,6 +2792,21 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (err)
 		goto err_free_data;
 
+	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+
+		spin_lock_irqsave(&data->lock, flags);
+		last_sess = &data->session[data->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &data->session[data->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&data->lock, flags);
+	}
+
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
 	case MDSP_DOMAIN_ID:
@@ -2819,22 +2834,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
-	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
-		struct fastrpc_session_ctx *last_sess;
-		struct fastrpc_session_ctx *dup_sess;
-		unsigned long flags;
-
-		spin_lock_irqsave(&data->lock, flags);
-		last_sess = &data->session[data->sesscount - 1];
-		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
-			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &data->session[data->sesscount++];
-			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
-		}
-		spin_unlock_irqrestore(&data->lock, flags);
-	}
-
 	return 0;
 
 err_deregister_fdev:

-- 
2.34.1

