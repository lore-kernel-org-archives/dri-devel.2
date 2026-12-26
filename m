Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AA5606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAaiS5Rb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA91110EAAF;
	Sun, 27 Dec 2026 17:53:29 +0000 (UTC)
Received: from mail-lr2-f9.google.com (mail-lr2-f9.google.com [74.125.230.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3403610E0C1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 05:01:17 +0000 (UTC)
Received: by mail-lr2-f9.google.com with SMTP id
 38308e7fff4ca-3c260d08c2eso21818381fa.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 21:01:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798261275; cv=none;
 d=google.com; s=arc-20260327;
 b=hsdtBB+5zrY+5FBhPcl6Z/QOZ8ZfuiBX0yzsYDcxPkSGIYO3OKaAmU9M5oTUKjOtYF
 ZGPOi2TkwRJ1WWbu/9xLEzkXhUuzg8A0evk7f9184pNm5RwlqgtBD05jnX895QsR7GOt
 bPGdEutD60cfTOAl0np9MuYPEgJEvGmSpvFJc0JmlK05BLPgqoWj/XB1Jj3p5rGTkNeJ
 wsI4xdhXoArtmP4zDw8FbNICvLtkqmj0vYED0XU6ga+++/mfD0ZLrtuidh1DMZjGqDzT
 WDFPQCsMrP/FpbunURPtZzA418Q+vVIOZP1Gxt6rH2aFLMOZRFMyvf+Os6XV1US/hIKe
 8WKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
 fh=d1Yqw7QFCRfBksgJIC9uBKZFs/vyaDfb9wr4RJbuXrM=;
 b=VUNoA4SR+y+IXbOLmQrxFphtobGabq3pScpWpGDDsNYKZkyYx9e817+hQnBbYEcYNc
 Ef+9146fX7mDlQt56f0jjYKQtDTYR4qYFM4aVmlVN1fAULY/ltZ0mxDUKIJAb2uwy+X+
 91xHR4CL7KaGrAhqMNllLo9PB+QaaNu4eYV1q3q+Wetl76lOunG5Q5v2xATME1xgyazf
 rukRFbpA2KJPDmcxAUMGJSaUylNxG0kaZzyKTNzcUjK2dkWPDkutEWoz08ofR88k/NNa
 fdXYUnOczdpLFbLR3zR5EEw8hpVCVeCRfQ2oDPLvhJVBOXwbqmANxD5u5VD9Qb6JaL4j
 2+WQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798261275; x=1798866075; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
 b=wAaiS5RbS4KHGJ2DeSMzfiLY35sVYf79KEEO0QyDGeMpdNeATNHl/8LT1E/vyFCc6d
 JEjMvoWmS7aYyCqoLBa9+bTj9jLzlXJYYNBTT0v7uJGEx6o70rPN63rQfz/YPHm3H580
 sKZpvgjr+iv0076As+CouokkKSpIPaLDVF+JxGOAks5lpfwiV1q1IgU9k/WvyNQd2Jq8
 RhbmCvJk9uPJ9KYKUhxy7jz0Qh9/45PvSEYtXkDtSZA5wnHKkyVuGp2nUka815GHLuop
 zmKtPJJ9gDtb9eTFuspeR1qwZV55GehaZnqroWk9qvacvc75N/eSyZFNGg3Cb8pY7vic
 CoXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798261275; x=1798866075;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
 b=P3uXimONR4ryw0rdKz3F2vNRhwEQkDo8u8aGpY57LlLNWPfS86jU6iAiGa37JJZ5Kt
 U6jksuZoC0bu1v/OpeBUser39hshkYQWlzYaZwW4ktpmqLLlRPuiYVhzyq7x3vOvqnOW
 6fSo++qy1vXuZaVYFGjiwtmvIHhsNpiPug23H2a4DekNx4bWuLZ/ryfuWoZba337a0eF
 6Py0TaLZONjbZ8c8mkpOaeIBmfOW9Y9P5jBNJS0PCEd3cYg6+jToroJwohFFvSHfW02O
 Epa264fObOFTpMKdfjAwJ38jJjCfduxztjcyp/UN19VXiaSIKgdUOJ2NvdL0C2v8Vlht
 qeDA==
X-Gm-Message-State: AB4q+uH7CNLaJg4oA9V9+VYedEQpXnDZSGekr/2Qgjx9mZMnzsD2gEBM
 pVwRkJuuRDhTx3Qhf/BnCM2qkRvBpbYIRWJqWPC+Og5hc/IZClnYt9THOhMxjVL2kOm/ZP/aX6I
 K5MrNR5xdXwTzxzNA0QhmzISotJzHmW8=
X-Gm-Gg: AZFdTZfUy9Oq8ljeHFTbcCx+p/nUoHwLUF1P9Gb1Q5zwcTQ+67jEWel2Ld8o2aZ09Gq
 5oRMmBnOZ35U0iAROcRkgLcPrS1Qezvsf5gRRlHhrN7Er/CQEnQEN7JyM/C+dbTeWuj6THqFVBy
 HcqNNK5jFdrkbMKnH+4URaVURCndwGgDUiRVfsIu3HbmY5b23RVhYWNMqe+dYtPm4NqSYiGwa21
 yJsVXO3wGlqA3z8pOm8BM/Fmcfm8upz4aO3PTNK0qDItnedZPeVOdq3EyRWnpmSJcqF2mNX3Y9a
 ZuSccbKjQXHTQxraDLLdedfWZKYtpK02sSbh09phnMLHreU+YxHeXI0YPlU9kPPLejFiv6oOuob
 P4Yo0VMKrm7bg5zWH2r1OF5andCL3nUHH2SzZwp6db2X/NaX62d85ab/zqo9coFNIT+KbBaarfa
 Wc+akA60+4jVhhJhQ2rTkos67exRjzTDC9qgf2My/QC7NVPUJjJrDo9GBY1oOuXVLIIN3BjoI=
X-Received: by 2002:a05:6512:696:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c5a3d2cf82mr3365380e87.60.1798261274418; Fri, 25 Dec 2026
 21:01:14 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:01:14 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:01:14 -0600
X-Gm-Features: Aa3M54plVO5TJVEp4yTwASSfmk0a0mlNETD5IZVDihQmuekmXID3CoBmyWxhuCQ
Message-ID: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
Subject: [PATCH] MAINTAINERS: fix stale DT binding path for MEGACHIPS
 STDPXXXX-GE-B850V3-FW
To: Peter Senna Tschudin <peter.senna@gmail.com>,
 Ian Ray <ian.ray@gehealthcare.com>, 
 Martyn Welch <martyn.welch@collabora.co.uk>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The binding was converted to YAML in commit 74459b0dacce ("dt-bindings:
display: bridge: convert megachips-stdpxxxx-ge-b850v3-fw.txt to yaml"),
but the MAINTAINERS entry still lists the removed .txt file. Update it
to the current .yaml path.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..007805c71f0a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17439,7 +17439,7 @@ M:	Peter Senna Tschudin <peter.senna@gmail.com>
 M:	Ian Ray <ian.ray@gehealthcare.com>
 M:	Martyn Welch <martyn.welch@collabora.co.uk>
 S:	Maintained
-F:	Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
+F:	Documentation/devicetree/bindings/display/bridge/megachips,stdp2690-ge-b850v3-fw.yaml
 F:	drivers/gpu/drm/bridge/megachips-stdpxxxx-ge-b850v3-fw.c

 MEGARAID SCSI/SAS DRIVERS
-- 
2.56.1
