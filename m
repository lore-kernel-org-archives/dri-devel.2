Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A91606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/FV4oG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUzoW8n5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5F1610EE37;
	Fri, 11 Dec 2026 17:08:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AE5310EE3A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:52 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH4EIT4071166
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=/rNIr/4rKZo
 GqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=; b=Y/FV4oG2tSQb16AgyYgCanSYm/a
 p+kbKH0bweBARvlAAhUuGRJ1Wnma4+ppgaIJKqeFrkmnk/ZSSCCh2IV3rh/Ej21Q
 iIUv5lML87Q7B4y2gl0EiG5YlqhftI5pEhA9xss1/yoF3Wg8T84CCYfTxtVqdMxj
 XiZJZUTvyzERMVdMcJEvARtZJ+ITRymcDRASLP8miCVXEz7Nb0xYP5E3exAoYtbW
 V5XTw9NX1UZ/T2j8OKFoFjba3s7IJQ5pw7Tu801NAQtBPTruNgd6AOk63q0G2PLc
 HrlBmt6Y3QYF1Dy5f4BU124Fk/hJAF6UAOMPBT2pBKL9HlwKE6qPErV+mOg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h00gn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b5361fb600so1022592a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797008870; x=1797613670;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/rNIr/4rKZoGqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=;
 b=aUzoW8n5qO4xl+bZwe020rySWDHBnj1qgzkjUqcyKXdiDv7COjOXUvP6xs7s5C0OZh
 z94fqJ+k02qKKgSW7iAOb+/J9QfGAfv1kUspRItrbhZYZbJ/pSvcr/Bi7dnVBRFYBAed
 fdQ/HW04/OkErkkZwOKN5rvWmTExHDRQr8jOqVApPZBMZ08E+2bRrNUHSPRVEEtbJgO9
 DLsrssvud6G4IqIExhHmT9sGYch+CxeL1Pl6mKa4iRsQinSSdMLbCtz0qg//vX0/ch0S
 5quDxUWIC1RNWXcxvxryxAScaybgOWTOqF1jISo9ilntwAxrsCIEdFCqExEIlhbbydXl
 fa1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008870; x=1797613670;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/rNIr/4rKZoGqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=;
 b=1TQmBrthz6h+GBtzvQ+upA+ovUJgdBKsoYtIuuA6jTQdGizg3bR1taxWW2wkkfIoW5
 Z43UO+4lDuwLwg0gXvlEZJfsvvTrR1dU1BQMEEUDWYPbUrWxgJdp4r9tu6MzLPPuPfP2
 ouy9R+7Muzu1DocyBWd7BU1Hld27uXcG6dvdonwjqkalNuPsNHm6sDhHhmBprDiZxixH
 vXniwpyxOYcLbFZtM8d7eV77TC1ZQaKNKojHc/7opAAT0TxQchme2/fkd3udk23Trk7A
 L4qGzG/iwQI9mMx3E4nI42nSYwkjPiISq/ftPLc9ni2H4ADMscS+EGq2eoxiGg4jD1lQ
 Uatw==
X-Forwarded-Encrypted: i=1;
 AL+hErFNA8Noh+zvEglXt0JczcMxnxd31Kxz23kqSjuws8sPnjUrVwELYeu6lLVcT1nlht/J3pmRv3AYOmA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH2OUrjUgtFmDQbQr/39skq1qfq26emM3mMvPNViJ2FBxAZPZgr
 cecJrozgmmH7rd8WrGhFlewIYDO38ecG/6VJIRhmcRRgcWOLH5CJnHtERP7x3OJ2CKoOyzGV15x
 N4z6a9YjBjM+m80CZiZX2LiJ/j8zC9bxBr+ZjCfxgIdbqMb7/ylTwpugnjAqnDgirFzJnl9E=
X-Gm-Gg: AZFdTZfEzT7K1AX3sbcoOOOYNtB5KVSNfOhQJYX53Tgq28QWpsoLFcawcL7gfg4FYTq
 FBIw0uZVDRM/INfso6ryWz27Q/QJMBSoL7HvmWVxPfpZlkM1z6OQKVZllp67E5h5VIMspakigx6
 djlwUgDqepqgZ69rFZiS9b3b/e34f+mJ+nzh59ZyBi3mlaSMY/xW6a+1uQ5fb8dTg90+KwCSE4z
 anrGVXmd4PGQMTkCc8pNbt4tDBXvGBnvy3QPCGVddji2FXeZTvtbcRygsd/SVDCNzNUSHuHze8t
 t+ywwtz9xaJl8V6DpZtek94PDV/m3tZvRU2PU+CL2Z62zeMTz8pweQNziXfcR4hmOARcd008tkU
 iKm446/Dh8pGEWPrcbHxF2l8/b+VUFMlG981Ce6twhHfvic1pxU6mSy4CGh0IRePUe1hK1wkm
X-Received: by 2002:a17:90b:4c0e:b0:3b5:aa21:c5d2 with SMTP id
 98e67ed59e1d1-3b8ba877f84mr2954376a91.54.1797008870310; 
 Fri, 11 Dec 2026 09:07:50 -0800 (PST)
X-Received: by 2002:a17:90b:4c0e:b0:3b5:aa21:c5d2 with SMTP id
 98e67ed59e1d1-3b8ba877f84mr2954328a91.54.1797008869648; 
 Fri, 11 Dec 2026 09:07:49 -0800 (PST)
Received: from hu-anane-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf08f1f9sm4577453a91.14.2026.12.11.09.07.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:07:49 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
 dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
Date: Fri, 11 Dec 2026 22:37:44 +0530
Message-Id: <20261211170744.3263129-1-anandu.e@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cb4d9a71-ac2a-4b36-8a73-eb7dc500796a@oss.qualcomm.com>
References: <cb4d9a71-ac2a-4b36-8a73-eb7dc500796a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX9XF3pM0f6TST
 Lv326XJ9rKZChw7MJc8Cn5ASm6Wi7GY08VWb8Ytx+kP1qODwbVe43aaYNdAMwNmzPi0FU1o3HBU
 gyN79TmzPE1r5CytfCp/y+zK/IEd620=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c2de7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=Yy5O9RkrHAmZlcD1VIMA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX4BXRVVp93bkA
 +tNFByVPDQrjcA+dkMhBOfbqmZUjjgD5O3ieYc7kqpf/qDUVq/YhmlVwSQnm8gSb+CQg2BScX/O
 uclIAxXjYzPDbJwXhvgfTBBriaLMn8s/TnYmu+w4Ucn9XlYRwi6zGtrt2J56BqmoAuPOGdDZk+o
 bjmQyWlu8iBCaukaOBHPl5+HPiuRJ1IqMk5Z7hhrRiaCusuZQXQc+qAVjobjZal6j8PekXoOmvS
 EdYHk8uNoFx01HHhKjS8somGMxwTneGOmEG5r4rCXoYdrYlQ/MQeMTUJpHvIbOSM31MLFGk1Ipc
 ufw44s5hra+VtO3mOBxzLr/mxCMLU41moAct85xvrIdJs9fyOpHan3k2d87bHb8hhNSwsAx+oYL
 D6eOnMARmJIIXUC1J1z1l0d2Fk1tkapJ/ka1PEI5je6fRvbb8qtuCb5rjLCQv1IYMixDg0lF47n
 FGWLuIIvOOJJtRlqf2Q==
X-Proofpoint-ORIG-GUID: -UUR-LKoEzMbY2YmuG5h_K2Yh1X9k8oA
X-Proofpoint-GUID: -UUR-LKoEzMbY2YmuG5h_K2Yh1X9k8oA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Konrad,

On 11/27/26 11:06 AM, Konrad Dybcio wrote:
> With capability discovery in place, can we drop the domain_id
> handling from the driver altogether?

Good question. I'd rather not fold that into this series -- I'll look
into it separately and send it as its own follow-up if it turns out
to be feasible, instead of mixing a domain_id rework into the
capability-query/unsigned-node change here.

Anandu
