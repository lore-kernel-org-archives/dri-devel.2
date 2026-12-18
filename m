Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9422606A697
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2i9nLJp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0ohT3ut
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AB25113524;
	Fri, 18 Dec 2026 09:58:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77E41113523
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:14 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q7JP479530
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=cOQ8nAoWY5fey3W+nvk1ut
 k2q+gtJ6p0E4OsmpPy6tU=; b=P2i9nLJptz5+ahnJaaWb6JWFo6HTTy6TwpUTSu
 2WdREuLjP1wiYP/EM0IOfYSvO3bPEJiN+Kou8STxoqLKH/6xXjlTMDMSkgGJVcgA
 DN3t7DDF/RaqJZfzYnk9hlmClPwvz4o9iZWZzPUo0s4y8zyBIqw7HJFd5K/oSemz
 DyyQi4s4ociaAqVk3iU2l1kbZAnBkTMtRAy2pzxRW0BqOFh+nvKFb7RzDdGqLWy1
 37buwmT1O2oc1DIYsQIl4NVYuQMpQal8XW0D64US9ueOxn6Z7ngOK+s4ptO8YM9w
 E574SpQr31hPqQzC/86tnjj64pDRWT1fEWvU82KUzHSEY0Ng==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb34w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a37bdbae0so371325385a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797587893; x=1798192693;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
 b=O0ohT3utO+AA+myfdwe+nvoOx69iX3eA+kQuFDch6HL4BDSrJltNx9CDyJd4F16ems
 HDJPU5KKiAxJUZgjiPkvqR7CSlhLc6Y6AKeoq3SdDRfH9LHE8ocw7sHMS3cJYaEcOYeE
 LDRvoqWfXo2nmaODq2cHJ7yJk6zIvrcyALB1b7imDrOCKPUvLPzEZZI3w/Qf1P+DgqpK
 d6RXLX6zlCcb1wuwPzQiw5H5ZtRZX2rc1UCMs1FwkwDJUXAqLJLXLZ59RwN8Rb02MBz4
 HS/sCh6OqoNu+wyb5M7q56B5HqJariIuodmMiyt9JZ4q2QcGekacKgc5cR563dVjQ6cs
 bexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587893; x=1798192693;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
 b=bHlqOCIGJhl3lx7t7NhVD5LZx59IRcpSt85TXCVHA9ErdfaOB63TSdGSWntOEp6eKq
 xrXdQHz+LFROxFtrNeW5g+W4YaKuOPnO8gkiO5vPJITKMAfAIVE064ooZZdnGy8YHffu
 /PYldFahNG8w+4iHoCrWvxGy/4SySuT0LLA6IomFkkBmP7qUcJ/0rxupXF+5MNjpf+WS
 hg3tdHMvE7kQZlXTuVdrwX3xNMHvJj1ZHn04sKPYC5BcemnJLh0qAqpztWW7GMbNC+Oz
 FqrMUEyFZBBwHSV5hK8NALjggw9ViEGW7KIySnjANT5VySDuX3tNzvNsD8OXsUguHyEc
 eCXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGrTluXx+3Awu5s1GEB7oGOMF7x9L6xeK4QZlcma8euw864U+Hx/QdQqlPTJzAPpHBSTK7r7u/bn20=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEyAdKFm6h9720Z0OfaMrilauN8IiWoBdXPR6rICRbnw62bRtDO
 JlKBfKjDR5wRdPsFVJCqEBUlXOvlNhyykgbinEr2AD/g3UgPDljMdU3fXTk7hHbnSA9u74VbQ76
 qXbLf36XFf17aPr7dtPIjovxl2UViYrJyxf/8D3q3gHkWC3yAN5Bo+rI2WuoOOuznO89R+GM=
X-Gm-Gg: AZFdTZc768CpLYe1bT4gZDip1Qsg19XKdPFH/CCLW6IcsoEbWje5ytPVQWqYCRbfWDF
 hHJFfuLSVtqRwUJNjQzhlWizR7MyclNSRPB8Wb12VrJOCQ+22BL/1IAxmAwH704bYiSbKK8KoHv
 8HM1GMYDnUMPlyxU7+8PfxIOhkN6+gW5go6RlxHA2es0kchTaPpAAhB83Yqj27JQCFvZkdGnYf4
 LmvjceaOkV28q2uH4EUbR8ojn0nOb70MLfcPa3seMJmHFFhliuliV9Ezo6Ezz6ujoRlnswm/PzG
 5xr13fTnFf1LG/WhscBjqOVirP1wdZBD0+FoyJPKg06MShRQJplSh/fxlkAlSNnu088w+MZHaBZ
 kItz8BgfjEXq3D7gh7E2GjCbagnZz36T/3peMW2cHwPEWO67b6u0gwQCglPnj0EWrYXSbcnWJxl
 onzblUsB0w5/kF
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id
 af79cd13be357-94f0e97a19amr891788985a.5.1797587892675; 
 Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id
 af79cd13be357-94f0e97a19amr891786685a.5.1797587892204; 
 Fri, 18 Dec 2026 01:58:12 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v3 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Fri, 18 Dec 2026 10:58:07 +0100
Message-Id: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK8DJWsC/23MQQ6CMBCF4auQrh3SzpQSXXkP46KWIk3EYguNh
 nB3CytN2EzyT/K+mUUbnI3sVMws2OSi888cdCiY6fTzbsE1uRlyVAKFhFbHMQwGJt1CVUlUNUn
 FibO8GIJt3XvTLtfcnYujD58NT2L97jtJgAAiJZGMaZSis4+xfE36YXzfl/mwlUv4S9T/BAIHi
 5oL4uoozW2HWJblCww8hrfwAAAA
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=+AdMY5TAtVQ5qBoCZOO9Qa+kGJxNSEUbHCgppls/3T4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOxSgevBngwmdmfoEm/qDmJdAK0pvFrztHzg
 EU1p6jjHOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsQAKCRAFnS7L/zaE
 w5B3D/0Qu71HzNrAchlyqMsu5dwAJ9OeDL0Klo7h/F0BKZoAmGPtdn2bakuAh3XTERgnfNptiwX
 AQRpI/oAWn8ZkBsbZmtHXUQXMqClcOU5nWDVl5eyfgLR/GZqpVcpuOm+qZzdsNDqES/EBXI3DhV
 ReUEWz6Nu27Mbkrc7wauPOVaDyL8gSXwROVXqNPQlOpS/CLgi2mYDu6XnAR8H0kakc9oCBfk3DF
 9z24yBX+/Ror43SZk+KoWC2grtBI4eLWEsftU+f/vC4e9dC1dDSzUjITPo8AwH2R1IiF3GGocCg
 gPeIBK0mRIgObrcIErCNNeBrh5MTnp6v/KpEOnmpS9erIfF64DFMszKNsKcZ6D/pPuq3JyfigpF
 YvY7mN9FD6uti3GLS3ALslvWcdEOvmqX34WtKouybxmUaRcg6TA6k51GDPfI/h6uhUid2qK1IHO
 DUGj4NQjqm5Q2wBK/x/VaBVQbmiKKMnUHZmNtftgqYoi0q7GxxlkDjRCJXTs7qXez0Dc6xy87De
 TNTXzBf568MMA1fZ49/nCKGjOy+HZ5JyRKo7Zm+2YLgRNvss8v82mQU7cnAsqTsUPxaeq3K9ji0
 intCYCWTQPfaVXty1Ro05vXwgTNwRkFqdffsPCyFRmcHnwcXg6jqyMtTxE9akb2mg8xCnCf4tv2
 P1tSE4+qS8xWyvw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXx9gtSEqKC+Od
 KeLNP4PL3zJvHULXwz+rMzxyJqsmHAcW0DM+dQYLbKGAp18fZQEhCdD/sXtne34xb2bfhPchXPv
 xB13TtXj+PAPSvPvzi453FXj1uher+IWVYas2F6P5EpNPKAJfbEJKm9EYb7ndTxCzfU8vNIE/tW
 PjNiTyVcQvZ+76Kl4PxTO72wBuI9ljwgAODhnn5YsB8SWYXVNkoh869fYIWImDUZPMxXjiQOxIg
 7A73eQ8WzO02kTcUv5iktACpyrVLp3xMQwZDg6c20jPwuF4TrI1SGA5BXlzqAfIHO1xNj4aVD/Y
 BUvRDpCVY5zHPUUQcyWvTPKYRB7wIU+TJ/xlx2hafjZIT9osSbN/PxUPqNuGhahwhm+0w82OrxT
 txgcLid3sZx52xXJl6mwITGGhJv2REKr9E2+neIlDZdD9Z4+4EjE+BP5PAFZpD6gWI0kSde2LHF
 36kLoyTsPFkxEY2tMig==
X-Proofpoint-ORIG-GUID: KabGFmvhpvPC36AVTKL8pjtd5eKP2e8R
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=HnW26SmT9QO_DAj2Gb8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5sIvNxyZ0TYc
 kcI8JO/YLmn01ObVwlmpKUX++PkmHmxU+HbcrOsC07OzZI7QXixc1uoc7B8UfJAjhBzoOptqOgM
 ZNXx7ekzZEC09MPpXGvBvQrj/d8iNdA=
X-Proofpoint-GUID: KabGFmvhpvPC36AVTKL8pjtd5eKP2e8R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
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

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v3:
- remove the fl field from struct fastrpc_buf as it's no longer used
- Link to v2: https://patch.msgid.link/20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com

Changes in v2:
- Don't take a reference to the user for every exported buffer, it
  creates a refcount cycle when the user maps its own exported buffer
  (Sashiko)
- Store the raw DMA API handle in struct fastrpc_buf instead and drop
  fastrpc_ipa_to_dma_addr(), which becomes unused
- Add a patch pinning the module for as long as the fastrpc device file
  is open
- Link to v1: https://patch.msgid.link/20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      misc: fastrpc: don't dereference the user from dma-buf callbacks
      misc: fastrpc: pin the module while a device file is open

 drivers/misc/fastrpc.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

