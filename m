Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146DB606A6A3
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAzSNnKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B40610E36A;
	Thu, 31 Dec 2026 23:59:43 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A65910E36A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:59:37 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so1884813c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761576; x=1799366376; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lf9Wf9BEC3bnVV6R5JZJyWV5COxc9/+jlJyLMG6G3FI=;
 b=sAzSNnKI8+FlS8b7ODdEGDYInM5EuZuYykHQ5Mq1dKQD7hGgJ8aCnSPcxvh9dcQk4Z
 mNWSm+3/Zvc5vQDJrB0XH6LeBaP68x2YwD/1qQ6rbYdUrqXDTdmP3wXLMt+6kvQLnQGq
 RNRlzSeoYSefqwZ6Sn7wtP7os5kVkL5dUooIoG2sm+JbNFISwSfPg+lDIEyJaSGKWKK+
 4HfLgm5JPjBSBfRq2/AOUJOigITHCd+n1VZaIoV5P06hndGD7zp2jHk4xcx2yPTNfsOL
 fCSL5k9KcIw3+6sx0C3PM1Perd3lF/2PKDFFlGvqnokjTq4D40Ah/tjce+sXZ9XCaHc2
 Yu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761576; x=1799366376;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lf9Wf9BEC3bnVV6R5JZJyWV5COxc9/+jlJyLMG6G3FI=;
 b=usrhXt6JOD0J556cDDqsIyaEe6cTSOZqDME0HZu/zP6f/BLPbpfKf5lRvXk8sWr9FD
 +zFjIP/ji0RfAWflSYATfAbl/Ho+Tryn3Ssvfqav5nUzJ6E7W+CMuoD8yB8R2dFBUyRv
 IdneNVeQnVi8OUi+l8XgMcmETbkJzU6akYAsCmdW4A81MXA8JFGMI1HALpivru/hXL3j
 ZqpX9XMu3t21Q7WgSe7DSgGxxl6+zTy01uTE0ElyKDihFWXgrq1ObikaeuvWa8rIhMZs
 PelMsPC775Phvcs1rp4K2r/Sd23Y0y7lc/8fJDdzzdXGXTWxhOVHiU9hmBZLQJmqxABW
 TIgw==
X-Gm-Message-State: AB4q+uHJhjVMjiz44juGC0+jq6073MUZRhV4zPiE34MVpBb3SEeDThI2
 /gZoefUBfj3VtZehiOmSpjwIkSWrCAX5WS4zCnXANHpJHIxp33JAbg0ClvaAnnNz
X-Gm-Gg: AZFdTZdEI87MfU1p6gTC0+hmldzggzqgzJFww1J+Qib6JrbbMpuWa24sSNw67B82df+
 HLaHjQQa/SD7dD9di1kiBWqSQ3+WDP7CPhd0BFZFbj9CId3qGvpPRsyeqgTSgcv3uusDTfVaqeL
 nQCdZqCg+iZ/EdsR3/1gejEzpE45l8FUDWTEgrLJcyxjX+BoJ3wR2SdFqPjdS24Lo/K9T57l5Zi
 YwNBaoQkywIJka23JLve7qDC6m2xuBD/cV0/hhrhNlaO3M2wZa7LuEzMOVLFNyNjT2qTGL41VWM
 Krcbsk4yYN5sDXW+okrLDJKackD3L9EFZztFS7ZWh/cIGM/62E6WZfDyaiXJkN3641aYkDH5NB+
 pC+RWUDkErDevLrj6peDvgh5c61nU9QAep6Ob/nHkiN2Sj8lUxYxtASbCYhWRBHzkYU1MA4hVFl
 gxlGxMwxBvMXm6pWW29u64peITU81jdFhzLCfCMY4F3Ad0/VPlnSp3DRba6MeINp+ag0+Iijmfk
 4D2+R5waCKCEdsQt6jXTTRcSbRRj2aaqnZ9QQ/SciXvgnZ5uOLrUSAW0YMgomkNkDjyuWmIV1rk
 jtlJjguEXG0PqAulHbDcohBQU20vMxQw31klYc/OaMQn9yZ4CRFwJAl8PQaGCa6ysQkg5CFkcbd
 eMT68Z3AQnpF1
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr43936648eec.32.1798761576179; 
 Thu, 31 Dec 2026 15:59:36 -0800 (PST)
Received: from localhost.localdomain
 ([2804:1254:20a2:ce00:88cb:af9b:d45c:814b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c078a3dsm68974685eec.26.2026.12.31.15.59.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 15:59:35 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH 0/2] drm/gma500: Identify the Poulsbo MSVDX decoder
Date: Thu, 31 Dec 2026 20:59:21 -0300
Message-ID: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I've been working on video decoding on my Dell Inspiron Mini 12.
This series adds the MSVDX register aperture and a default-off auxiliary
device for Poulsbo (8086:8108, revision 06).

The series does not load firmware, touch decoder registers, enable DMA
or expose a video node. The actual decoder will follow separately.

The original draft was built against Linux v7.4 on i386, including
built-in and modular configurations (linked object only, not a .ko).
This passive series has not been tested on hardware.

Base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

Happy New Year!
Gabriel
